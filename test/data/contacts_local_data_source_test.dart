import 'dart:convert';

import 'package:contacts_manager/data/datasources/local/app_database.dart';
import 'package:contacts_manager/data/datasources/local/contacts_local_data_source.dart';
import 'package:contacts_manager/domain/entities/contact.dart';
import 'package:contacts_manager/domain/entities/sync_operation.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fixtures.dart';
import '../helpers/test_database.dart';

void main() {
  late AppDatabase db;
  late ContactsLocalDataSource local;
  late DateTime now;

  setUp(() {
    db = createTestDatabase();
    now = fixtureNow;
    local = ContactsLocalDataSource(db, clock: () => now);
  });

  tearDown(() async {
    await db.close();
  });

  group('offline search and sorting', () {
    test('filters locally by full name or email case-insensitively', () async {
      await local.upsertRemoteContacts([
        sampleUserDto(id: 1, firstName: 'Emily', lastName: 'Johnson', email: 'emily@acme.io'),
        sampleUserDto(id: 2, firstName: 'Michael', lastName: 'Brown', email: 'm.brown@meru.dev'),
      ], startSortOrder: 0);

      final byName = await local.watchContacts(query: 'emi').first;
      expect(byName.map((c) => c.firstName), ['Emily']);

      final byEmail = await local.watchContacts(query: 'MERU.DEV').first;
      expect(byEmail.map((c) => c.firstName), ['Michael']);
    });

    test('supports name and city sort options', () async {
      await local.upsertRemoteContacts([
        sampleUserDto(id: 1, firstName: 'Zara', lastName: 'Khan', city: 'Mumbai'),
        sampleUserDto(id: 2, firstName: 'Aarav', lastName: 'Mehta', city: 'Delhi'),
        sampleUserDto(id: 3, firstName: 'Maya', lastName: 'Rao', city: 'Bengaluru'),
      ], startSortOrder: 0);

      final byName = await local.watchContacts(sort: ContactSortOption.nameAsc).first;
      expect(byName.map((c) => c.firstName), ['Aarav', 'Maya', 'Zara']);

      final byCity = await local.watchContacts(sort: ContactSortOption.cityAsc).first;
      expect(byCity.map((c) => c.addressCity), ['Bengaluru', 'Delhi', 'Mumbai']);
    });
  });

  group('offline mutation coalescing', () {
    test('CREATE then UPDATE merges payload into existing CREATE queue item', () async {
      await local.createLocalContact(
        localId: 'loc_1',
        draft: sampleDraft(firstName: 'First', email: 'first@example.com'),
      );

      now = now.add(const Duration(seconds: 5));
      final updated = await local.updateLocalContact(
        localId: 'loc_1',
        draft: sampleDraft(firstName: 'Updated', email: 'updated@example.com'),
      );

      expect(updated.firstName, 'Updated');
      expect(updated.syncStatus, SyncStatus.pending);
      expect(updated.isLocalOnly, isTrue);

      final queue = await local.getDuePendingQueueItems(now);
      expect(queue, hasLength(1));
      expect(queue.single.operation, SyncOperationType.create);
      final payload = jsonDecode(queue.single.payloadJson) as Map<String, dynamic>;
      expect(payload['firstName'], 'Updated');
      expect(payload['email'], 'updated@example.com');
    });

    test('CREATE then DELETE cancels queue entry and purges contact locally', () async {
      await local.createLocalContact(localId: 'loc_temp', draft: sampleDraft());
      await local.deleteLocalContact('loc_temp');

      final contacts = await local.watchContacts().first;
      expect(contacts, isEmpty);
      expect(await local.getContactRowById('loc_temp'), isNull);
      expect(await local.getDuePendingQueueItems(now), isEmpty);
    });

    test('UPDATE then UPDATE keeps a single UPDATE with latest payload', () async {
      await local.upsertRemoteContacts([sampleUserDto(id: 5)], startSortOrder: 0);
      await local.updateLocalContact(
        localId: 'srv_5',
        draft: sampleDraft(firstName: 'V1'),
      );
      now = now.add(const Duration(seconds: 2));
      await local.updateLocalContact(
        localId: 'srv_5',
        draft: sampleDraft(firstName: 'V2'),
      );

      final queue = await local.getDuePendingQueueItems(now);
      expect(queue, hasLength(1));
      expect(queue.single.operation, SyncOperationType.update);
      final payload = jsonDecode(queue.single.payloadJson) as Map<String, dynamic>;
      expect(payload['firstName'], 'V2');
    });

    test('UPDATE then DELETE replaces UPDATE with DELETE and hides contact', () async {
      await local.upsertRemoteContacts([sampleUserDto(id: 9)], startSortOrder: 0);
      await local.updateLocalContact(
        localId: 'srv_9',
        draft: sampleDraft(firstName: 'Edited'),
      );
      await local.deleteLocalContact('srv_9');

      final visible = await local.watchContacts().first;
      expect(visible, isEmpty);

      final queue = await local.getDuePendingQueueItems(now);
      expect(queue, hasLength(1));
      expect(queue.single.operation, SyncOperationType.delete);
    });
  });

  group('refresh conflict protection', () {
    test('does not overwrite pending local edit or synced delete tombstone', () async {
      await local.upsertRemoteContacts([
        sampleUserDto(id: 1, firstName: 'Original1'),
        sampleUserDto(id: 2, firstName: 'Original2'),
      ], startSortOrder: 0);

      // Edit #1 locally (pending) and delete #2 locally + mark delete synced.
      await local.updateLocalContact(
        localId: 'srv_1',
        draft: sampleDraft(firstName: 'LocalEdit'),
      );
      await local.deleteLocalContact('srv_2');
      final deleteItem = (await local.getDuePendingQueueItems(now)).firstWhere(
        (i) => i.contactLocalId == 'srv_2',
      );
      await local.markQueueItemSucceeded(item: deleteItem);

      // Simulate pull-to-refresh returning stale server data from DummyJSON.
      await local.upsertRemoteContacts([
        sampleUserDto(id: 1, firstName: 'ServerStale1'),
        sampleUserDto(id: 2, firstName: 'ServerResurrect2'),
      ], startSortOrder: 0);

      final contacts = await local.watchContacts().first;
      expect(contacts.map((c) => c.localId), ['srv_1']);
      expect(contacts.single.firstName, 'LocalEdit');
      expect(contacts.single.syncStatus, SyncStatus.pending);
    });

    test('preserves queue item mutated while CREATE was in flight', () async {
      await local.createLocalContact(
        localId: 'loc_race',
        draft: sampleDraft(firstName: 'Initial'),
      );
      final inFlightItem = (await local.getDuePendingQueueItems(now)).single;

      // User edits the contact while the HTTP POST is still in flight.
      now = now.add(const Duration(seconds: 3));
      await local.updateLocalContact(
        localId: 'loc_race',
        draft: sampleDraft(firstName: 'EditedInFlight'),
      );

      // Original CREATE returns server id 209.
      await local.markQueueItemSucceeded(
        item: inFlightItem,
        assignedServerId: 209,
      );

      final row = await local.getContactRowById('loc_race');
      expect(row?.serverId, 209);
      expect(row?.isLocalOnly, isFalse);
      expect(row?.syncStatus, SyncStatus.pending.name);

      final remaining = await local.getDuePendingQueueItems(now);
      expect(remaining, hasLength(1));
      expect(remaining.single.operation, SyncOperationType.update);
    });
  });
}
