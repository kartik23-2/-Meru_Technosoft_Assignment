# Contacts Manager — Offline-First Flutter App

An offline-first **Contacts Manager** built in Flutter for the Meru Technosoft take-home assignment. The local SQLite database (Drift) is the single source of truth; mutations made offline are applied optimistically, persisted to a transactional `sync_queue`, and flushed automatically when connectivity returns.

- **Flutter**: `3.50.1` (`channel stable`)
- **Dart**: `3.14.0`
- **Data source**: [`https://dummyjson.com/users`](https://dummyjson.com/docs/users) (no API key required; writes are simulated server-side)

---

## Setup & Run Commands

```bash
# 1. Install dependencies
flutter pub get

# 2. (Optional) Regenerate Freezed / JSON / Drift files after schema or model edits
dart run build_runner build

# 3. Run static analysis
flutter analyze

# 4. Run all unit & widget tests (single documented command)
flutter test

# 5. Run tests with coverage report (outputs coverage/lcov.info)
flutter test --coverage

# 6. Run the app on a connected device or emulator
flutter run

# 7. Build a debug APK (Android SDK required)
flutter build apk --debug
```

---

## Architecture

Layered architecture with strict dependency direction (`presentation → domain ← data`). Widgets contain zero networking or database logic.

```mermaid
flowchart TB
  subgraph Presentation["Presentation (lib/presentation)"]
    Screens["ContactsListScreen · ContactDetailScreen · ContactFormScreen"]
    Widgets["ContactListTile · ContactAvatar · SyncBanner · SyncStatusBadge · StateViews"]
    Controllers["Riverpod Notifiers & StreamProviders\n(debounced search, pagination, form validation)"]
  end

  subgraph Domain["Domain (lib/domain)"]
    Entities["Contact · ContactDraft · SyncQueueItem · SyncSummary · AppFailure"]
    RepoIf["ContactsRepository (abstract interface)"]
    UseCases["Watch/Refresh/LoadNextPage/Search/Detail/Create/Update/Delete/Sync Use Cases"]
    Validator["ContactValidator"]
  end

  subgraph Data["Data (lib/data)"]
    RepoImpl["ContactsRepositoryImpl"]
    SyncEngine["SyncEngine (single-flight queue + backoff)"]
    LocalDS["ContactsLocalDataSource (Drift SQLite transactions)"]
    RemoteDS["ContactsRemoteDataSource (Dio + CancelToken)"]
    Conn["ConnectivityService (connectivity_plus)"]
  end

  Screens --> Controllers
  Widgets --> Controllers
  Controllers --> UseCases
  Controllers --> Validator
  UseCases --> RepoIf
  RepoImpl -.implements.-> RepoIf
  RepoImpl --> LocalDS
  RepoImpl --> RemoteDS
  RepoImpl --> SyncEngine
  SyncEngine --> LocalDS
  SyncEngine --> RemoteDS
  SyncEngine --> Conn
```

### Folder Structure

```text
lib/
├── core/        # Constants, Riverpod DI providers, Dio client, Connectivity, GoRouter, Theme, initials helper
├── domain/      # Immutable entities, sealed AppFailure, repository interface, use cases, ContactValidator
├── data/        # Drift database + local DS, DummyJSON DTOs + mapper, Dio remote DS, SyncEngine, repo impl
└── presentation/# Riverpod controllers/providers, 3 screens (list/detail/form), reusable overflow-safe widgets
```

### Key Choices & Reasoning

- **State management & DI — Riverpod (`flutter_riverpod`)**: Provides compile-safe dependency injection and reactive `StreamProvider` / `Notifier` primitives in one library, eliminating separate `get_it` boilerplate and keeping widget-test overrides minimal.
- **Local storage — Drift (SQLite)**: Offers compile-time verified SQL, ACID transactions (critical for updating a contact row and coalescing its sync-queue entry atomically), reactive `watch()` streams for local-as-truth UI, and `NativeDatabase.memory()` for fast deterministic unit tests.
- **Networking — Dio**: Built-in connect/receive/send timeouts, request cancellation via `CancelToken` (for stale-search protection), and structured `DioException` mapping into domain `AppFailure` types.
- **Models & Routing**: `freezed` + `json_serializable` for immutable entities/DTOs; `go_router` for declarative routes (`/`, `/contacts/new`, `/contacts/:id`, `/contacts/:id/edit`).

---

## Offline-First Sync Queue & Conflict Handling

### Why `local_id` + `server_id`?
DummyJSON's simulated `POST /users/add` **always returns `id: 209`**. Using the server ID as the SQLite primary key would overwrite the first offline-created contact when a second one syncs. This app uses a `TEXT PRIMARY KEY` (`local_id`):
- Server-fetched contacts: `'srv_<id>'` (deterministic upsert key on pagination/refresh)
- Locally created contacts: UUID v4 `'loc_<uuid>'`
- `server_id` is stored separately as a nullable, non-unique integer.

### Sync Flow & Exponential Backoff

```mermaid
sequenceDiagram
  participant UI
  participant Repo as ContactsRepositoryImpl
  participant DB as Drift SQLite
  participant Engine as SyncEngine
  participant API as DummyJSON

  UI->>Repo: create / update / delete
  Repo->>DB: Transaction: mutate contact + coalesce sync_queue
  DB-->>UI: Reactive stream updates list & badge immediately
  Repo->>Engine: flushPending() (non-blocking)
  loop Due pending items (FIFO, single-flight mutex)
    Engine->>API: POST / PUT / DELETE (with timeouts)
    alt 2xx Success
      Engine->>DB: Delete queue row; mark synced (tombstone on remote DELETE)
    else Transient failure / timeout / 5xx
      Engine->>DB: attemptCount++; nextRetryAt = now + min(2s * 2^(n-1), 60s)
    else Non-retryable 4xx or maxAttempts (5) reached
      Engine->>DB: Mark queue & contact status = failed; surface Retry button
    end
  end
```

- **Backoff schedule**: `2s → 4s → 8s → 16s → 32s` (capped at `60s`, max `5` attempts) via pure, unit-tested `BackoffCalculator`.
- **Auto-flush on reconnect**: `connectivity_plus` listener triggers `flushPending()` on `offline → online`.
- **Mid-sync drop**: Connection loss stops the loop cleanly after the current item so completed items stay synced and remaining items stay queued without duplication.
- **Persistent failures**: Marked `failed` on both `sync_queue` and `contacts`, surfaced in the top `SyncBanner`, on the row badge, and on the detail screen with one-tap **Retry**.

### Conflict & Ordering Coalescing Rules (All Handled Atomically)

| Existing Pending Queue Op | New Local Action | Result in SQLite & `sync_queue` |
| --- | --- | --- |
| *(none)* | `CREATE` | Insert contact (`pending`, `isLocalOnly=true`); enqueue `CREATE` |
| `CREATE` (not yet synced) | `UPDATE` | Update contact row; **merge payload into existing `CREATE`** (no stray `UPDATE`) |
| `CREATE` (not yet synced) | `DELETE` | **Delete queue item & purge local row** (never hits server) |
| `UPDATE` | `UPDATE` | Update contact row; **overwrite payload** (last-write-wins) |
| `UPDATE` | `DELETE` | Soft-delete row (`isDeleted=true`); **replace `UPDATE` with `DELETE`** |
| *(none)* | `DELETE` | Soft-delete row; enqueue `DELETE` |

Additional conflict guards:
- **Pull-to-refresh vs. local mutations**: `upsertRemoteContacts` skips any row with `syncStatus != 'synced'` or `isDeleted == true` so DummyJSON's simulated API cannot overwrite pending local edits or resurrect deleted contacts.
- **Delete tombstones**: After a server-backed contact's `DELETE` succeeds on DummyJSON, a local tombstone (`isDeleted=true, syncStatus='synced'`) prevents page-1 refreshes from resurrecting it.
- **In-flight edit during `CREATE`**: If the user edits a contact while its `CREATE` HTTP request is still in flight, `markQueueItemSucceeded` detects the newer `updatedAt`, stores the assigned `serverId`, converts the queue row from `create` to `update`, and leaves `syncStatus='pending'` so the newer edit still syncs.

---

## Edge Cases Covered (§4)

1. **First run offline (empty cache)**: Shows dedicated offline-empty state with a **Retry** button — no crash or infinite spinner.
2. **Connection drop mid-pagination / mid-sync**: Mid-pagination retains cached rows and renders a retry footer; mid-sync preserves remaining queue items and resumes on reconnect.
3. **Rapid typing in search (stale responses)**: `350ms` debounce timer + `CancelToken` cancellation + monotonic `requestId` guard drops out-of-order responses.
4. **Offline create → edit / delete before sync**: Handled via `local_id` UUID + transactional coalescing matrix above.
5. **Duplicate submission (double-tap Save)**: Synchronous `isSubmitting` guard in `ContactFormController` + disabled button with spinner.
6. **Very long names / unusual characters**: `Expanded` + `TextOverflow.ellipsis`, wrapping detail text, and grapheme-safe initials using `characters`.
7. **Rotation / small screens / text scaling**: `SafeArea`, scrollable bodies, `Wrap` badges; verified at `320×568` (`2.0x` text scale) and `800×360` landscape.

---

## Testing & Coverage

Single command:

```bash
flutter test
```

All **50 unit & widget tests pass**. Measured coverage via `flutter test --coverage` (excluding generated `*.g.dart` / `*.freezed.dart` files):

| Layer | Covered Lines | Coverage |
| --- | --- | --- |
| `lib/domain/` | 70 / 101 | **~69.3%** |
| `lib/data/` | 517 / 709 | **~72.9%** |
| `lib/presentation/` | 490 / 811 | **~60.4%** |
| `lib/core/` | 58 / 141 | **~41.1%** |
| **Total (`lib/`)** | **1135 / 1762** | **~64.4%** |

Test suites cover:
- Domain: `ContactValidator` (names, emails, phones, Unicode, boundaries)
- Data: `BackoffCalculator`, `ContactMapper`, `ContactsRemoteDataSourceImpl` + `DioException` mapping, `ContactsLocalDataSource` (offline search, sort, coalescing matrix, refresh conflict, tombstones, in-flight race), `SyncEngine` (offline, duplicate `id: 209`, exponential backoff, max attempts, manual retry, non-retryable 400, mid-sync drop, reconnect auto-flush), `ContactsRepositoryImpl` (first-run offline, pagination failure retention, stale-search cancellation, offline CRUD)
- Presentation: `ContactsListScreen` (offline empty + retry, avatars/badges, delete confirmation dialog, 350ms search debounce), `ContactFormScreen` (inline validation, double-tap Save guard, edit pre-fill), responsive overflow tests (`320×568` @ `2.0x`, `800×360` @ `1.5x`, emojis/CJK/long names)

---

## Completed, Skipped & Known Issues

### Completed
- All §2 functional requirements (paginated list, pull-to-refresh, distinct states, debounced + offline search, detail screen, validated create/edit form, optimistic delete with confirmation)
- Full §2.4 offline-first sync engine (local-as-truth Drift streams, persistent queue, per-row badges, banner, exponential backoff, reconnect auto-flush, coalescing & tombstones)
- All §3 technical requirements & §3.1 tests
- All §4 edge cases
- Bonus (§6): persisted light/dark theme toggle (`shared_preferences`), local sort options (Default / Name A–Z / City A–Z), GitHub Actions CI workflow (`.github/workflows/ci.yml`)

### Skipped / Intentional Trade-offs
- Golden tests and custom SVG illustrations skipped to keep scope focused and avoid brittle cross-OS font diffs.
- Avatar images use `Image.network` with deterministic initials fallback rather than adding a separate disk image-cache database.
- Backoff retries run via an in-app `Timer` while foregrounded and immediately on connectivity changes/app restart (no OS-level WorkManager background job, to avoid over-engineering).

### Known Issues
- Flutter `3.50.1` emits informational deprecation notices for `package:flutter/material.dart` (transitioning toward `package:material_ui`). Kept `package:flutter/material.dart` intentionally for compatibility with reviewers on slightly earlier Flutter `3.x` stable releases; zero warnings or errors exist.
- Because `dummyjson.com` simulates writes without persisting them, clearing app storage resets local contacts to the server dataset.

---

## Assumptions

- `firstName`, `email`, and `phone` are required on create/edit; `lastName`, `company`, `jobTitle`, `city`, and `country` are optional.
- Page size is `20` items (`limit=20&skip=offset`) to demonstrate smooth infinite scrolling across DummyJSON's `208` users.
- Network reachability relies on `connectivity_plus` paired with actual request error handling (a Wi-Fi interface with no internet falls back gracefully and triggers retry/backoff).
- Remote search caches matching contacts into SQLite without modifying pagination `skip` offsets.
