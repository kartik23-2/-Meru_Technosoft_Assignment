// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ContactsTableTable extends ContactsTable
    with TableInfo<$ContactsTableTable, ContactRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContactsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _localIdMeta = const VerificationMeta(
    'localId',
  );
  @override
  late final GeneratedColumn<String> localId = GeneratedColumn<String>(
    'local_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  @override
  late final GeneratedColumn<int> serverId = GeneratedColumn<int>(
    'server_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _firstNameMeta = const VerificationMeta(
    'firstName',
  );
  @override
  late final GeneratedColumn<String> firstName = GeneratedColumn<String>(
    'first_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastNameMeta = const VerificationMeta(
    'lastName',
  );
  @override
  late final GeneratedColumn<String> lastName = GeneratedColumn<String>(
    'last_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _fullNameLowerMeta = const VerificationMeta(
    'fullNameLower',
  );
  @override
  late final GeneratedColumn<String> fullNameLower = GeneratedColumn<String>(
    'full_name_lower',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ageMeta = const VerificationMeta('age');
  @override
  late final GeneratedColumn<int> age = GeneratedColumn<int>(
    'age',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _birthDateMeta = const VerificationMeta(
    'birthDate',
  );
  @override
  late final GeneratedColumn<String> birthDate = GeneratedColumn<String>(
    'birth_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bloodGroupMeta = const VerificationMeta(
    'bloodGroup',
  );
  @override
  late final GeneratedColumn<String> bloodGroup = GeneratedColumn<String>(
    'blood_group',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _universityMeta = const VerificationMeta(
    'university',
  );
  @override
  late final GeneratedColumn<String> university = GeneratedColumn<String>(
    'university',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _companyNameMeta = const VerificationMeta(
    'companyName',
  );
  @override
  late final GeneratedColumn<String> companyName = GeneratedColumn<String>(
    'company_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _companyTitleMeta = const VerificationMeta(
    'companyTitle',
  );
  @override
  late final GeneratedColumn<String> companyTitle = GeneratedColumn<String>(
    'company_title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _companyDepartmentMeta = const VerificationMeta(
    'companyDepartment',
  );
  @override
  late final GeneratedColumn<String> companyDepartment =
      GeneratedColumn<String>(
        'company_department',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _addressStreetMeta = const VerificationMeta(
    'addressStreet',
  );
  @override
  late final GeneratedColumn<String> addressStreet = GeneratedColumn<String>(
    'address_street',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressCityMeta = const VerificationMeta(
    'addressCity',
  );
  @override
  late final GeneratedColumn<String> addressCity = GeneratedColumn<String>(
    'address_city',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressStateMeta = const VerificationMeta(
    'addressState',
  );
  @override
  late final GeneratedColumn<String> addressState = GeneratedColumn<String>(
    'address_state',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressPostalCodeMeta = const VerificationMeta(
    'addressPostalCode',
  );
  @override
  late final GeneratedColumn<String> addressPostalCode =
      GeneratedColumn<String>(
        'address_postal_code',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _addressCountryMeta = const VerificationMeta(
    'addressCountry',
  );
  @override
  late final GeneratedColumn<String> addressCountry = GeneratedColumn<String>(
    'address_country',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  static const VerificationMeta _syncErrorMeta = const VerificationMeta(
    'syncError',
  );
  @override
  late final GeneratedColumn<String> syncError = GeneratedColumn<String>(
    'sync_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isLocalOnlyMeta = const VerificationMeta(
    'isLocalOnly',
  );
  @override
  late final GeneratedColumn<bool> isLocalOnly = GeneratedColumn<bool>(
    'is_local_only',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_local_only" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    localId,
    serverId,
    firstName,
    lastName,
    fullNameLower,
    email,
    phone,
    username,
    age,
    gender,
    birthDate,
    bloodGroup,
    imageUrl,
    university,
    companyName,
    companyTitle,
    companyDepartment,
    addressStreet,
    addressCity,
    addressState,
    addressPostalCode,
    addressCountry,
    syncStatus,
    syncError,
    isDeleted,
    isLocalOnly,
    sortOrder,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'contacts';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContactRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('local_id')) {
      context.handle(
        _localIdMeta,
        localId.isAcceptableOrUnknown(data['local_id']!, _localIdMeta),
      );
    } else if (isInserting) {
      context.missing(_localIdMeta);
    }
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
    }
    if (data.containsKey('first_name')) {
      context.handle(
        _firstNameMeta,
        firstName.isAcceptableOrUnknown(data['first_name']!, _firstNameMeta),
      );
    } else if (isInserting) {
      context.missing(_firstNameMeta);
    }
    if (data.containsKey('last_name')) {
      context.handle(
        _lastNameMeta,
        lastName.isAcceptableOrUnknown(data['last_name']!, _lastNameMeta),
      );
    }
    if (data.containsKey('full_name_lower')) {
      context.handle(
        _fullNameLowerMeta,
        fullNameLower.isAcceptableOrUnknown(
          data['full_name_lower']!,
          _fullNameLowerMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fullNameLowerMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    }
    if (data.containsKey('age')) {
      context.handle(
        _ageMeta,
        age.isAcceptableOrUnknown(data['age']!, _ageMeta),
      );
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    }
    if (data.containsKey('birth_date')) {
      context.handle(
        _birthDateMeta,
        birthDate.isAcceptableOrUnknown(data['birth_date']!, _birthDateMeta),
      );
    }
    if (data.containsKey('blood_group')) {
      context.handle(
        _bloodGroupMeta,
        bloodGroup.isAcceptableOrUnknown(data['blood_group']!, _bloodGroupMeta),
      );
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('university')) {
      context.handle(
        _universityMeta,
        university.isAcceptableOrUnknown(data['university']!, _universityMeta),
      );
    }
    if (data.containsKey('company_name')) {
      context.handle(
        _companyNameMeta,
        companyName.isAcceptableOrUnknown(
          data['company_name']!,
          _companyNameMeta,
        ),
      );
    }
    if (data.containsKey('company_title')) {
      context.handle(
        _companyTitleMeta,
        companyTitle.isAcceptableOrUnknown(
          data['company_title']!,
          _companyTitleMeta,
        ),
      );
    }
    if (data.containsKey('company_department')) {
      context.handle(
        _companyDepartmentMeta,
        companyDepartment.isAcceptableOrUnknown(
          data['company_department']!,
          _companyDepartmentMeta,
        ),
      );
    }
    if (data.containsKey('address_street')) {
      context.handle(
        _addressStreetMeta,
        addressStreet.isAcceptableOrUnknown(
          data['address_street']!,
          _addressStreetMeta,
        ),
      );
    }
    if (data.containsKey('address_city')) {
      context.handle(
        _addressCityMeta,
        addressCity.isAcceptableOrUnknown(
          data['address_city']!,
          _addressCityMeta,
        ),
      );
    }
    if (data.containsKey('address_state')) {
      context.handle(
        _addressStateMeta,
        addressState.isAcceptableOrUnknown(
          data['address_state']!,
          _addressStateMeta,
        ),
      );
    }
    if (data.containsKey('address_postal_code')) {
      context.handle(
        _addressPostalCodeMeta,
        addressPostalCode.isAcceptableOrUnknown(
          data['address_postal_code']!,
          _addressPostalCodeMeta,
        ),
      );
    }
    if (data.containsKey('address_country')) {
      context.handle(
        _addressCountryMeta,
        addressCountry.isAcceptableOrUnknown(
          data['address_country']!,
          _addressCountryMeta,
        ),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('sync_error')) {
      context.handle(
        _syncErrorMeta,
        syncError.isAcceptableOrUnknown(data['sync_error']!, _syncErrorMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('is_local_only')) {
      context.handle(
        _isLocalOnlyMeta,
        isLocalOnly.isAcceptableOrUnknown(
          data['is_local_only']!,
          _isLocalOnlyMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {localId};
  @override
  ContactRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContactRow(
      localId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_id'],
      )!,
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_id'],
      ),
      firstName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}first_name'],
      )!,
      lastName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_name'],
      )!,
      fullNameLower: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name_lower'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      ),
      age: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}age'],
      ),
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      ),
      birthDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}birth_date'],
      ),
      bloodGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}blood_group'],
      ),
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
      university: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}university'],
      ),
      companyName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}company_name'],
      ),
      companyTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}company_title'],
      ),
      companyDepartment: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}company_department'],
      ),
      addressStreet: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address_street'],
      ),
      addressCity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address_city'],
      ),
      addressState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address_state'],
      ),
      addressPostalCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address_postal_code'],
      ),
      addressCountry: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address_country'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      syncError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_error'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      isLocalOnly: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_local_only'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ContactsTableTable createAlias(String alias) {
    return $ContactsTableTable(attachedDatabase, alias);
  }
}

class ContactRow extends DataClass implements Insertable<ContactRow> {
  final String localId;
  final int? serverId;
  final String firstName;
  final String lastName;
  final String fullNameLower;
  final String email;
  final String phone;
  final String? username;
  final int? age;
  final String? gender;
  final String? birthDate;
  final String? bloodGroup;
  final String? imageUrl;
  final String? university;
  final String? companyName;
  final String? companyTitle;
  final String? companyDepartment;
  final String? addressStreet;
  final String? addressCity;
  final String? addressState;
  final String? addressPostalCode;
  final String? addressCountry;
  final String syncStatus;
  final String? syncError;
  final bool isDeleted;
  final bool isLocalOnly;
  final int? sortOrder;
  final int updatedAt;
  const ContactRow({
    required this.localId,
    this.serverId,
    required this.firstName,
    required this.lastName,
    required this.fullNameLower,
    required this.email,
    required this.phone,
    this.username,
    this.age,
    this.gender,
    this.birthDate,
    this.bloodGroup,
    this.imageUrl,
    this.university,
    this.companyName,
    this.companyTitle,
    this.companyDepartment,
    this.addressStreet,
    this.addressCity,
    this.addressState,
    this.addressPostalCode,
    this.addressCountry,
    required this.syncStatus,
    this.syncError,
    required this.isDeleted,
    required this.isLocalOnly,
    this.sortOrder,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['local_id'] = Variable<String>(localId);
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<int>(serverId);
    }
    map['first_name'] = Variable<String>(firstName);
    map['last_name'] = Variable<String>(lastName);
    map['full_name_lower'] = Variable<String>(fullNameLower);
    map['email'] = Variable<String>(email);
    map['phone'] = Variable<String>(phone);
    if (!nullToAbsent || username != null) {
      map['username'] = Variable<String>(username);
    }
    if (!nullToAbsent || age != null) {
      map['age'] = Variable<int>(age);
    }
    if (!nullToAbsent || gender != null) {
      map['gender'] = Variable<String>(gender);
    }
    if (!nullToAbsent || birthDate != null) {
      map['birth_date'] = Variable<String>(birthDate);
    }
    if (!nullToAbsent || bloodGroup != null) {
      map['blood_group'] = Variable<String>(bloodGroup);
    }
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    if (!nullToAbsent || university != null) {
      map['university'] = Variable<String>(university);
    }
    if (!nullToAbsent || companyName != null) {
      map['company_name'] = Variable<String>(companyName);
    }
    if (!nullToAbsent || companyTitle != null) {
      map['company_title'] = Variable<String>(companyTitle);
    }
    if (!nullToAbsent || companyDepartment != null) {
      map['company_department'] = Variable<String>(companyDepartment);
    }
    if (!nullToAbsent || addressStreet != null) {
      map['address_street'] = Variable<String>(addressStreet);
    }
    if (!nullToAbsent || addressCity != null) {
      map['address_city'] = Variable<String>(addressCity);
    }
    if (!nullToAbsent || addressState != null) {
      map['address_state'] = Variable<String>(addressState);
    }
    if (!nullToAbsent || addressPostalCode != null) {
      map['address_postal_code'] = Variable<String>(addressPostalCode);
    }
    if (!nullToAbsent || addressCountry != null) {
      map['address_country'] = Variable<String>(addressCountry);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    if (!nullToAbsent || syncError != null) {
      map['sync_error'] = Variable<String>(syncError);
    }
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['is_local_only'] = Variable<bool>(isLocalOnly);
    if (!nullToAbsent || sortOrder != null) {
      map['sort_order'] = Variable<int>(sortOrder);
    }
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  ContactsTableCompanion toCompanion(bool nullToAbsent) {
    return ContactsTableCompanion(
      localId: Value(localId),
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
      firstName: Value(firstName),
      lastName: Value(lastName),
      fullNameLower: Value(fullNameLower),
      email: Value(email),
      phone: Value(phone),
      username: username == null && nullToAbsent
          ? const Value.absent()
          : Value(username),
      age: age == null && nullToAbsent ? const Value.absent() : Value(age),
      gender: gender == null && nullToAbsent
          ? const Value.absent()
          : Value(gender),
      birthDate: birthDate == null && nullToAbsent
          ? const Value.absent()
          : Value(birthDate),
      bloodGroup: bloodGroup == null && nullToAbsent
          ? const Value.absent()
          : Value(bloodGroup),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      university: university == null && nullToAbsent
          ? const Value.absent()
          : Value(university),
      companyName: companyName == null && nullToAbsent
          ? const Value.absent()
          : Value(companyName),
      companyTitle: companyTitle == null && nullToAbsent
          ? const Value.absent()
          : Value(companyTitle),
      companyDepartment: companyDepartment == null && nullToAbsent
          ? const Value.absent()
          : Value(companyDepartment),
      addressStreet: addressStreet == null && nullToAbsent
          ? const Value.absent()
          : Value(addressStreet),
      addressCity: addressCity == null && nullToAbsent
          ? const Value.absent()
          : Value(addressCity),
      addressState: addressState == null && nullToAbsent
          ? const Value.absent()
          : Value(addressState),
      addressPostalCode: addressPostalCode == null && nullToAbsent
          ? const Value.absent()
          : Value(addressPostalCode),
      addressCountry: addressCountry == null && nullToAbsent
          ? const Value.absent()
          : Value(addressCountry),
      syncStatus: Value(syncStatus),
      syncError: syncError == null && nullToAbsent
          ? const Value.absent()
          : Value(syncError),
      isDeleted: Value(isDeleted),
      isLocalOnly: Value(isLocalOnly),
      sortOrder: sortOrder == null && nullToAbsent
          ? const Value.absent()
          : Value(sortOrder),
      updatedAt: Value(updatedAt),
    );
  }

  factory ContactRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContactRow(
      localId: serializer.fromJson<String>(json['localId']),
      serverId: serializer.fromJson<int?>(json['serverId']),
      firstName: serializer.fromJson<String>(json['firstName']),
      lastName: serializer.fromJson<String>(json['lastName']),
      fullNameLower: serializer.fromJson<String>(json['fullNameLower']),
      email: serializer.fromJson<String>(json['email']),
      phone: serializer.fromJson<String>(json['phone']),
      username: serializer.fromJson<String?>(json['username']),
      age: serializer.fromJson<int?>(json['age']),
      gender: serializer.fromJson<String?>(json['gender']),
      birthDate: serializer.fromJson<String?>(json['birthDate']),
      bloodGroup: serializer.fromJson<String?>(json['bloodGroup']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      university: serializer.fromJson<String?>(json['university']),
      companyName: serializer.fromJson<String?>(json['companyName']),
      companyTitle: serializer.fromJson<String?>(json['companyTitle']),
      companyDepartment: serializer.fromJson<String?>(
        json['companyDepartment'],
      ),
      addressStreet: serializer.fromJson<String?>(json['addressStreet']),
      addressCity: serializer.fromJson<String?>(json['addressCity']),
      addressState: serializer.fromJson<String?>(json['addressState']),
      addressPostalCode: serializer.fromJson<String?>(
        json['addressPostalCode'],
      ),
      addressCountry: serializer.fromJson<String?>(json['addressCountry']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      syncError: serializer.fromJson<String?>(json['syncError']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      isLocalOnly: serializer.fromJson<bool>(json['isLocalOnly']),
      sortOrder: serializer.fromJson<int?>(json['sortOrder']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'localId': serializer.toJson<String>(localId),
      'serverId': serializer.toJson<int?>(serverId),
      'firstName': serializer.toJson<String>(firstName),
      'lastName': serializer.toJson<String>(lastName),
      'fullNameLower': serializer.toJson<String>(fullNameLower),
      'email': serializer.toJson<String>(email),
      'phone': serializer.toJson<String>(phone),
      'username': serializer.toJson<String?>(username),
      'age': serializer.toJson<int?>(age),
      'gender': serializer.toJson<String?>(gender),
      'birthDate': serializer.toJson<String?>(birthDate),
      'bloodGroup': serializer.toJson<String?>(bloodGroup),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'university': serializer.toJson<String?>(university),
      'companyName': serializer.toJson<String?>(companyName),
      'companyTitle': serializer.toJson<String?>(companyTitle),
      'companyDepartment': serializer.toJson<String?>(companyDepartment),
      'addressStreet': serializer.toJson<String?>(addressStreet),
      'addressCity': serializer.toJson<String?>(addressCity),
      'addressState': serializer.toJson<String?>(addressState),
      'addressPostalCode': serializer.toJson<String?>(addressPostalCode),
      'addressCountry': serializer.toJson<String?>(addressCountry),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'syncError': serializer.toJson<String?>(syncError),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'isLocalOnly': serializer.toJson<bool>(isLocalOnly),
      'sortOrder': serializer.toJson<int?>(sortOrder),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  ContactRow copyWith({
    String? localId,
    Value<int?> serverId = const Value.absent(),
    String? firstName,
    String? lastName,
    String? fullNameLower,
    String? email,
    String? phone,
    Value<String?> username = const Value.absent(),
    Value<int?> age = const Value.absent(),
    Value<String?> gender = const Value.absent(),
    Value<String?> birthDate = const Value.absent(),
    Value<String?> bloodGroup = const Value.absent(),
    Value<String?> imageUrl = const Value.absent(),
    Value<String?> university = const Value.absent(),
    Value<String?> companyName = const Value.absent(),
    Value<String?> companyTitle = const Value.absent(),
    Value<String?> companyDepartment = const Value.absent(),
    Value<String?> addressStreet = const Value.absent(),
    Value<String?> addressCity = const Value.absent(),
    Value<String?> addressState = const Value.absent(),
    Value<String?> addressPostalCode = const Value.absent(),
    Value<String?> addressCountry = const Value.absent(),
    String? syncStatus,
    Value<String?> syncError = const Value.absent(),
    bool? isDeleted,
    bool? isLocalOnly,
    Value<int?> sortOrder = const Value.absent(),
    int? updatedAt,
  }) => ContactRow(
    localId: localId ?? this.localId,
    serverId: serverId.present ? serverId.value : this.serverId,
    firstName: firstName ?? this.firstName,
    lastName: lastName ?? this.lastName,
    fullNameLower: fullNameLower ?? this.fullNameLower,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    username: username.present ? username.value : this.username,
    age: age.present ? age.value : this.age,
    gender: gender.present ? gender.value : this.gender,
    birthDate: birthDate.present ? birthDate.value : this.birthDate,
    bloodGroup: bloodGroup.present ? bloodGroup.value : this.bloodGroup,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    university: university.present ? university.value : this.university,
    companyName: companyName.present ? companyName.value : this.companyName,
    companyTitle: companyTitle.present ? companyTitle.value : this.companyTitle,
    companyDepartment: companyDepartment.present
        ? companyDepartment.value
        : this.companyDepartment,
    addressStreet: addressStreet.present
        ? addressStreet.value
        : this.addressStreet,
    addressCity: addressCity.present ? addressCity.value : this.addressCity,
    addressState: addressState.present ? addressState.value : this.addressState,
    addressPostalCode: addressPostalCode.present
        ? addressPostalCode.value
        : this.addressPostalCode,
    addressCountry: addressCountry.present
        ? addressCountry.value
        : this.addressCountry,
    syncStatus: syncStatus ?? this.syncStatus,
    syncError: syncError.present ? syncError.value : this.syncError,
    isDeleted: isDeleted ?? this.isDeleted,
    isLocalOnly: isLocalOnly ?? this.isLocalOnly,
    sortOrder: sortOrder.present ? sortOrder.value : this.sortOrder,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ContactRow copyWithCompanion(ContactsTableCompanion data) {
    return ContactRow(
      localId: data.localId.present ? data.localId.value : this.localId,
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
      firstName: data.firstName.present ? data.firstName.value : this.firstName,
      lastName: data.lastName.present ? data.lastName.value : this.lastName,
      fullNameLower: data.fullNameLower.present
          ? data.fullNameLower.value
          : this.fullNameLower,
      email: data.email.present ? data.email.value : this.email,
      phone: data.phone.present ? data.phone.value : this.phone,
      username: data.username.present ? data.username.value : this.username,
      age: data.age.present ? data.age.value : this.age,
      gender: data.gender.present ? data.gender.value : this.gender,
      birthDate: data.birthDate.present ? data.birthDate.value : this.birthDate,
      bloodGroup: data.bloodGroup.present
          ? data.bloodGroup.value
          : this.bloodGroup,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      university: data.university.present
          ? data.university.value
          : this.university,
      companyName: data.companyName.present
          ? data.companyName.value
          : this.companyName,
      companyTitle: data.companyTitle.present
          ? data.companyTitle.value
          : this.companyTitle,
      companyDepartment: data.companyDepartment.present
          ? data.companyDepartment.value
          : this.companyDepartment,
      addressStreet: data.addressStreet.present
          ? data.addressStreet.value
          : this.addressStreet,
      addressCity: data.addressCity.present
          ? data.addressCity.value
          : this.addressCity,
      addressState: data.addressState.present
          ? data.addressState.value
          : this.addressState,
      addressPostalCode: data.addressPostalCode.present
          ? data.addressPostalCode.value
          : this.addressPostalCode,
      addressCountry: data.addressCountry.present
          ? data.addressCountry.value
          : this.addressCountry,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      syncError: data.syncError.present ? data.syncError.value : this.syncError,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      isLocalOnly: data.isLocalOnly.present
          ? data.isLocalOnly.value
          : this.isLocalOnly,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContactRow(')
          ..write('localId: $localId, ')
          ..write('serverId: $serverId, ')
          ..write('firstName: $firstName, ')
          ..write('lastName: $lastName, ')
          ..write('fullNameLower: $fullNameLower, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('username: $username, ')
          ..write('age: $age, ')
          ..write('gender: $gender, ')
          ..write('birthDate: $birthDate, ')
          ..write('bloodGroup: $bloodGroup, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('university: $university, ')
          ..write('companyName: $companyName, ')
          ..write('companyTitle: $companyTitle, ')
          ..write('companyDepartment: $companyDepartment, ')
          ..write('addressStreet: $addressStreet, ')
          ..write('addressCity: $addressCity, ')
          ..write('addressState: $addressState, ')
          ..write('addressPostalCode: $addressPostalCode, ')
          ..write('addressCountry: $addressCountry, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('syncError: $syncError, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('isLocalOnly: $isLocalOnly, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    localId,
    serverId,
    firstName,
    lastName,
    fullNameLower,
    email,
    phone,
    username,
    age,
    gender,
    birthDate,
    bloodGroup,
    imageUrl,
    university,
    companyName,
    companyTitle,
    companyDepartment,
    addressStreet,
    addressCity,
    addressState,
    addressPostalCode,
    addressCountry,
    syncStatus,
    syncError,
    isDeleted,
    isLocalOnly,
    sortOrder,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContactRow &&
          other.localId == this.localId &&
          other.serverId == this.serverId &&
          other.firstName == this.firstName &&
          other.lastName == this.lastName &&
          other.fullNameLower == this.fullNameLower &&
          other.email == this.email &&
          other.phone == this.phone &&
          other.username == this.username &&
          other.age == this.age &&
          other.gender == this.gender &&
          other.birthDate == this.birthDate &&
          other.bloodGroup == this.bloodGroup &&
          other.imageUrl == this.imageUrl &&
          other.university == this.university &&
          other.companyName == this.companyName &&
          other.companyTitle == this.companyTitle &&
          other.companyDepartment == this.companyDepartment &&
          other.addressStreet == this.addressStreet &&
          other.addressCity == this.addressCity &&
          other.addressState == this.addressState &&
          other.addressPostalCode == this.addressPostalCode &&
          other.addressCountry == this.addressCountry &&
          other.syncStatus == this.syncStatus &&
          other.syncError == this.syncError &&
          other.isDeleted == this.isDeleted &&
          other.isLocalOnly == this.isLocalOnly &&
          other.sortOrder == this.sortOrder &&
          other.updatedAt == this.updatedAt);
}

class ContactsTableCompanion extends UpdateCompanion<ContactRow> {
  final Value<String> localId;
  final Value<int?> serverId;
  final Value<String> firstName;
  final Value<String> lastName;
  final Value<String> fullNameLower;
  final Value<String> email;
  final Value<String> phone;
  final Value<String?> username;
  final Value<int?> age;
  final Value<String?> gender;
  final Value<String?> birthDate;
  final Value<String?> bloodGroup;
  final Value<String?> imageUrl;
  final Value<String?> university;
  final Value<String?> companyName;
  final Value<String?> companyTitle;
  final Value<String?> companyDepartment;
  final Value<String?> addressStreet;
  final Value<String?> addressCity;
  final Value<String?> addressState;
  final Value<String?> addressPostalCode;
  final Value<String?> addressCountry;
  final Value<String> syncStatus;
  final Value<String?> syncError;
  final Value<bool> isDeleted;
  final Value<bool> isLocalOnly;
  final Value<int?> sortOrder;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const ContactsTableCompanion({
    this.localId = const Value.absent(),
    this.serverId = const Value.absent(),
    this.firstName = const Value.absent(),
    this.lastName = const Value.absent(),
    this.fullNameLower = const Value.absent(),
    this.email = const Value.absent(),
    this.phone = const Value.absent(),
    this.username = const Value.absent(),
    this.age = const Value.absent(),
    this.gender = const Value.absent(),
    this.birthDate = const Value.absent(),
    this.bloodGroup = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.university = const Value.absent(),
    this.companyName = const Value.absent(),
    this.companyTitle = const Value.absent(),
    this.companyDepartment = const Value.absent(),
    this.addressStreet = const Value.absent(),
    this.addressCity = const Value.absent(),
    this.addressState = const Value.absent(),
    this.addressPostalCode = const Value.absent(),
    this.addressCountry = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.syncError = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.isLocalOnly = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ContactsTableCompanion.insert({
    required String localId,
    this.serverId = const Value.absent(),
    required String firstName,
    this.lastName = const Value.absent(),
    required String fullNameLower,
    this.email = const Value.absent(),
    this.phone = const Value.absent(),
    this.username = const Value.absent(),
    this.age = const Value.absent(),
    this.gender = const Value.absent(),
    this.birthDate = const Value.absent(),
    this.bloodGroup = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.university = const Value.absent(),
    this.companyName = const Value.absent(),
    this.companyTitle = const Value.absent(),
    this.companyDepartment = const Value.absent(),
    this.addressStreet = const Value.absent(),
    this.addressCity = const Value.absent(),
    this.addressState = const Value.absent(),
    this.addressPostalCode = const Value.absent(),
    this.addressCountry = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.syncError = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.isLocalOnly = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : localId = Value(localId),
       firstName = Value(firstName),
       fullNameLower = Value(fullNameLower),
       updatedAt = Value(updatedAt);
  static Insertable<ContactRow> custom({
    Expression<String>? localId,
    Expression<int>? serverId,
    Expression<String>? firstName,
    Expression<String>? lastName,
    Expression<String>? fullNameLower,
    Expression<String>? email,
    Expression<String>? phone,
    Expression<String>? username,
    Expression<int>? age,
    Expression<String>? gender,
    Expression<String>? birthDate,
    Expression<String>? bloodGroup,
    Expression<String>? imageUrl,
    Expression<String>? university,
    Expression<String>? companyName,
    Expression<String>? companyTitle,
    Expression<String>? companyDepartment,
    Expression<String>? addressStreet,
    Expression<String>? addressCity,
    Expression<String>? addressState,
    Expression<String>? addressPostalCode,
    Expression<String>? addressCountry,
    Expression<String>? syncStatus,
    Expression<String>? syncError,
    Expression<bool>? isDeleted,
    Expression<bool>? isLocalOnly,
    Expression<int>? sortOrder,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (localId != null) 'local_id': localId,
      if (serverId != null) 'server_id': serverId,
      if (firstName != null) 'first_name': firstName,
      if (lastName != null) 'last_name': lastName,
      if (fullNameLower != null) 'full_name_lower': fullNameLower,
      if (email != null) 'email': email,
      if (phone != null) 'phone': phone,
      if (username != null) 'username': username,
      if (age != null) 'age': age,
      if (gender != null) 'gender': gender,
      if (birthDate != null) 'birth_date': birthDate,
      if (bloodGroup != null) 'blood_group': bloodGroup,
      if (imageUrl != null) 'image_url': imageUrl,
      if (university != null) 'university': university,
      if (companyName != null) 'company_name': companyName,
      if (companyTitle != null) 'company_title': companyTitle,
      if (companyDepartment != null) 'company_department': companyDepartment,
      if (addressStreet != null) 'address_street': addressStreet,
      if (addressCity != null) 'address_city': addressCity,
      if (addressState != null) 'address_state': addressState,
      if (addressPostalCode != null) 'address_postal_code': addressPostalCode,
      if (addressCountry != null) 'address_country': addressCountry,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (syncError != null) 'sync_error': syncError,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (isLocalOnly != null) 'is_local_only': isLocalOnly,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ContactsTableCompanion copyWith({
    Value<String>? localId,
    Value<int?>? serverId,
    Value<String>? firstName,
    Value<String>? lastName,
    Value<String>? fullNameLower,
    Value<String>? email,
    Value<String>? phone,
    Value<String?>? username,
    Value<int?>? age,
    Value<String?>? gender,
    Value<String?>? birthDate,
    Value<String?>? bloodGroup,
    Value<String?>? imageUrl,
    Value<String?>? university,
    Value<String?>? companyName,
    Value<String?>? companyTitle,
    Value<String?>? companyDepartment,
    Value<String?>? addressStreet,
    Value<String?>? addressCity,
    Value<String?>? addressState,
    Value<String?>? addressPostalCode,
    Value<String?>? addressCountry,
    Value<String>? syncStatus,
    Value<String?>? syncError,
    Value<bool>? isDeleted,
    Value<bool>? isLocalOnly,
    Value<int?>? sortOrder,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return ContactsTableCompanion(
      localId: localId ?? this.localId,
      serverId: serverId ?? this.serverId,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      fullNameLower: fullNameLower ?? this.fullNameLower,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      username: username ?? this.username,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      birthDate: birthDate ?? this.birthDate,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      imageUrl: imageUrl ?? this.imageUrl,
      university: university ?? this.university,
      companyName: companyName ?? this.companyName,
      companyTitle: companyTitle ?? this.companyTitle,
      companyDepartment: companyDepartment ?? this.companyDepartment,
      addressStreet: addressStreet ?? this.addressStreet,
      addressCity: addressCity ?? this.addressCity,
      addressState: addressState ?? this.addressState,
      addressPostalCode: addressPostalCode ?? this.addressPostalCode,
      addressCountry: addressCountry ?? this.addressCountry,
      syncStatus: syncStatus ?? this.syncStatus,
      syncError: syncError ?? this.syncError,
      isDeleted: isDeleted ?? this.isDeleted,
      isLocalOnly: isLocalOnly ?? this.isLocalOnly,
      sortOrder: sortOrder ?? this.sortOrder,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (localId.present) {
      map['local_id'] = Variable<String>(localId.value);
    }
    if (serverId.present) {
      map['server_id'] = Variable<int>(serverId.value);
    }
    if (firstName.present) {
      map['first_name'] = Variable<String>(firstName.value);
    }
    if (lastName.present) {
      map['last_name'] = Variable<String>(lastName.value);
    }
    if (fullNameLower.present) {
      map['full_name_lower'] = Variable<String>(fullNameLower.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (age.present) {
      map['age'] = Variable<int>(age.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (birthDate.present) {
      map['birth_date'] = Variable<String>(birthDate.value);
    }
    if (bloodGroup.present) {
      map['blood_group'] = Variable<String>(bloodGroup.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (university.present) {
      map['university'] = Variable<String>(university.value);
    }
    if (companyName.present) {
      map['company_name'] = Variable<String>(companyName.value);
    }
    if (companyTitle.present) {
      map['company_title'] = Variable<String>(companyTitle.value);
    }
    if (companyDepartment.present) {
      map['company_department'] = Variable<String>(companyDepartment.value);
    }
    if (addressStreet.present) {
      map['address_street'] = Variable<String>(addressStreet.value);
    }
    if (addressCity.present) {
      map['address_city'] = Variable<String>(addressCity.value);
    }
    if (addressState.present) {
      map['address_state'] = Variable<String>(addressState.value);
    }
    if (addressPostalCode.present) {
      map['address_postal_code'] = Variable<String>(addressPostalCode.value);
    }
    if (addressCountry.present) {
      map['address_country'] = Variable<String>(addressCountry.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (syncError.present) {
      map['sync_error'] = Variable<String>(syncError.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (isLocalOnly.present) {
      map['is_local_only'] = Variable<bool>(isLocalOnly.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContactsTableCompanion(')
          ..write('localId: $localId, ')
          ..write('serverId: $serverId, ')
          ..write('firstName: $firstName, ')
          ..write('lastName: $lastName, ')
          ..write('fullNameLower: $fullNameLower, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('username: $username, ')
          ..write('age: $age, ')
          ..write('gender: $gender, ')
          ..write('birthDate: $birthDate, ')
          ..write('bloodGroup: $bloodGroup, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('university: $university, ')
          ..write('companyName: $companyName, ')
          ..write('companyTitle: $companyTitle, ')
          ..write('companyDepartment: $companyDepartment, ')
          ..write('addressStreet: $addressStreet, ')
          ..write('addressCity: $addressCity, ')
          ..write('addressState: $addressState, ')
          ..write('addressPostalCode: $addressPostalCode, ')
          ..write('addressCountry: $addressCountry, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('syncError: $syncError, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('isLocalOnly: $isLocalOnly, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncQueueTableTable extends SyncQueueTable
    with TableInfo<$SyncQueueTableTable, SyncQueueRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQueueTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _contactLocalIdMeta = const VerificationMeta(
    'contactLocalId',
  );
  @override
  late final GeneratedColumn<String> contactLocalId = GeneratedColumn<String>(
    'contact_local_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attemptCountMeta = const VerificationMeta(
    'attemptCount',
  );
  @override
  late final GeneratedColumn<int> attemptCount = GeneratedColumn<int>(
    'attempt_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _maxAttemptsMeta = const VerificationMeta(
    'maxAttempts',
  );
  @override
  late final GeneratedColumn<int> maxAttempts = GeneratedColumn<int>(
    'max_attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(5),
  );
  static const VerificationMeta _nextRetryAtMeta = const VerificationMeta(
    'nextRetryAt',
  );
  @override
  late final GeneratedColumn<int> nextRetryAt = GeneratedColumn<int>(
    'next_retry_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    contactLocalId,
    operation,
    payloadJson,
    attemptCount,
    maxAttempts,
    nextRetryAt,
    lastError,
    status,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_queue';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncQueueRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('contact_local_id')) {
      context.handle(
        _contactLocalIdMeta,
        contactLocalId.isAcceptableOrUnknown(
          data['contact_local_id']!,
          _contactLocalIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contactLocalIdMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('attempt_count')) {
      context.handle(
        _attemptCountMeta,
        attemptCount.isAcceptableOrUnknown(
          data['attempt_count']!,
          _attemptCountMeta,
        ),
      );
    }
    if (data.containsKey('max_attempts')) {
      context.handle(
        _maxAttemptsMeta,
        maxAttempts.isAcceptableOrUnknown(
          data['max_attempts']!,
          _maxAttemptsMeta,
        ),
      );
    }
    if (data.containsKey('next_retry_at')) {
      context.handle(
        _nextRetryAtMeta,
        nextRetryAt.isAcceptableOrUnknown(
          data['next_retry_at']!,
          _nextRetryAtMeta,
        ),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncQueueRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQueueRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      contactLocalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_local_id'],
      )!,
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      attemptCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempt_count'],
      )!,
      maxAttempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_attempts'],
      )!,
      nextRetryAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_retry_at'],
      ),
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SyncQueueTableTable createAlias(String alias) {
    return $SyncQueueTableTable(attachedDatabase, alias);
  }
}

class SyncQueueRow extends DataClass implements Insertable<SyncQueueRow> {
  final int id;
  final String contactLocalId;
  final String operation;
  final String payloadJson;
  final int attemptCount;
  final int maxAttempts;
  final int? nextRetryAt;
  final String? lastError;
  final String status;
  final int createdAt;
  final int updatedAt;
  const SyncQueueRow({
    required this.id,
    required this.contactLocalId,
    required this.operation,
    required this.payloadJson,
    required this.attemptCount,
    required this.maxAttempts,
    this.nextRetryAt,
    this.lastError,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['contact_local_id'] = Variable<String>(contactLocalId);
    map['operation'] = Variable<String>(operation);
    map['payload_json'] = Variable<String>(payloadJson);
    map['attempt_count'] = Variable<int>(attemptCount);
    map['max_attempts'] = Variable<int>(maxAttempts);
    if (!nullToAbsent || nextRetryAt != null) {
      map['next_retry_at'] = Variable<int>(nextRetryAt);
    }
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  SyncQueueTableCompanion toCompanion(bool nullToAbsent) {
    return SyncQueueTableCompanion(
      id: Value(id),
      contactLocalId: Value(contactLocalId),
      operation: Value(operation),
      payloadJson: Value(payloadJson),
      attemptCount: Value(attemptCount),
      maxAttempts: Value(maxAttempts),
      nextRetryAt: nextRetryAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextRetryAt),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      status: Value(status),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SyncQueueRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQueueRow(
      id: serializer.fromJson<int>(json['id']),
      contactLocalId: serializer.fromJson<String>(json['contactLocalId']),
      operation: serializer.fromJson<String>(json['operation']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      attemptCount: serializer.fromJson<int>(json['attemptCount']),
      maxAttempts: serializer.fromJson<int>(json['maxAttempts']),
      nextRetryAt: serializer.fromJson<int?>(json['nextRetryAt']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'contactLocalId': serializer.toJson<String>(contactLocalId),
      'operation': serializer.toJson<String>(operation),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'attemptCount': serializer.toJson<int>(attemptCount),
      'maxAttempts': serializer.toJson<int>(maxAttempts),
      'nextRetryAt': serializer.toJson<int?>(nextRetryAt),
      'lastError': serializer.toJson<String?>(lastError),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  SyncQueueRow copyWith({
    int? id,
    String? contactLocalId,
    String? operation,
    String? payloadJson,
    int? attemptCount,
    int? maxAttempts,
    Value<int?> nextRetryAt = const Value.absent(),
    Value<String?> lastError = const Value.absent(),
    String? status,
    int? createdAt,
    int? updatedAt,
  }) => SyncQueueRow(
    id: id ?? this.id,
    contactLocalId: contactLocalId ?? this.contactLocalId,
    operation: operation ?? this.operation,
    payloadJson: payloadJson ?? this.payloadJson,
    attemptCount: attemptCount ?? this.attemptCount,
    maxAttempts: maxAttempts ?? this.maxAttempts,
    nextRetryAt: nextRetryAt.present ? nextRetryAt.value : this.nextRetryAt,
    lastError: lastError.present ? lastError.value : this.lastError,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SyncQueueRow copyWithCompanion(SyncQueueTableCompanion data) {
    return SyncQueueRow(
      id: data.id.present ? data.id.value : this.id,
      contactLocalId: data.contactLocalId.present
          ? data.contactLocalId.value
          : this.contactLocalId,
      operation: data.operation.present ? data.operation.value : this.operation,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      attemptCount: data.attemptCount.present
          ? data.attemptCount.value
          : this.attemptCount,
      maxAttempts: data.maxAttempts.present
          ? data.maxAttempts.value
          : this.maxAttempts,
      nextRetryAt: data.nextRetryAt.present
          ? data.nextRetryAt.value
          : this.nextRetryAt,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueRow(')
          ..write('id: $id, ')
          ..write('contactLocalId: $contactLocalId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('attemptCount: $attemptCount, ')
          ..write('maxAttempts: $maxAttempts, ')
          ..write('nextRetryAt: $nextRetryAt, ')
          ..write('lastError: $lastError, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    contactLocalId,
    operation,
    payloadJson,
    attemptCount,
    maxAttempts,
    nextRetryAt,
    lastError,
    status,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQueueRow &&
          other.id == this.id &&
          other.contactLocalId == this.contactLocalId &&
          other.operation == this.operation &&
          other.payloadJson == this.payloadJson &&
          other.attemptCount == this.attemptCount &&
          other.maxAttempts == this.maxAttempts &&
          other.nextRetryAt == this.nextRetryAt &&
          other.lastError == this.lastError &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SyncQueueTableCompanion extends UpdateCompanion<SyncQueueRow> {
  final Value<int> id;
  final Value<String> contactLocalId;
  final Value<String> operation;
  final Value<String> payloadJson;
  final Value<int> attemptCount;
  final Value<int> maxAttempts;
  final Value<int?> nextRetryAt;
  final Value<String?> lastError;
  final Value<String> status;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  const SyncQueueTableCompanion({
    this.id = const Value.absent(),
    this.contactLocalId = const Value.absent(),
    this.operation = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.attemptCount = const Value.absent(),
    this.maxAttempts = const Value.absent(),
    this.nextRetryAt = const Value.absent(),
    this.lastError = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SyncQueueTableCompanion.insert({
    this.id = const Value.absent(),
    required String contactLocalId,
    required String operation,
    required String payloadJson,
    this.attemptCount = const Value.absent(),
    this.maxAttempts = const Value.absent(),
    this.nextRetryAt = const Value.absent(),
    this.lastError = const Value.absent(),
    this.status = const Value.absent(),
    required int createdAt,
    required int updatedAt,
  }) : contactLocalId = Value(contactLocalId),
       operation = Value(operation),
       payloadJson = Value(payloadJson),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SyncQueueRow> custom({
    Expression<int>? id,
    Expression<String>? contactLocalId,
    Expression<String>? operation,
    Expression<String>? payloadJson,
    Expression<int>? attemptCount,
    Expression<int>? maxAttempts,
    Expression<int>? nextRetryAt,
    Expression<String>? lastError,
    Expression<String>? status,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (contactLocalId != null) 'contact_local_id': contactLocalId,
      if (operation != null) 'operation': operation,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (attemptCount != null) 'attempt_count': attemptCount,
      if (maxAttempts != null) 'max_attempts': maxAttempts,
      if (nextRetryAt != null) 'next_retry_at': nextRetryAt,
      if (lastError != null) 'last_error': lastError,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SyncQueueTableCompanion copyWith({
    Value<int>? id,
    Value<String>? contactLocalId,
    Value<String>? operation,
    Value<String>? payloadJson,
    Value<int>? attemptCount,
    Value<int>? maxAttempts,
    Value<int?>? nextRetryAt,
    Value<String?>? lastError,
    Value<String>? status,
    Value<int>? createdAt,
    Value<int>? updatedAt,
  }) {
    return SyncQueueTableCompanion(
      id: id ?? this.id,
      contactLocalId: contactLocalId ?? this.contactLocalId,
      operation: operation ?? this.operation,
      payloadJson: payloadJson ?? this.payloadJson,
      attemptCount: attemptCount ?? this.attemptCount,
      maxAttempts: maxAttempts ?? this.maxAttempts,
      nextRetryAt: nextRetryAt ?? this.nextRetryAt,
      lastError: lastError ?? this.lastError,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (contactLocalId.present) {
      map['contact_local_id'] = Variable<String>(contactLocalId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (attemptCount.present) {
      map['attempt_count'] = Variable<int>(attemptCount.value);
    }
    if (maxAttempts.present) {
      map['max_attempts'] = Variable<int>(maxAttempts.value);
    }
    if (nextRetryAt.present) {
      map['next_retry_at'] = Variable<int>(nextRetryAt.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueTableCompanion(')
          ..write('id: $id, ')
          ..write('contactLocalId: $contactLocalId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('attemptCount: $attemptCount, ')
          ..write('maxAttempts: $maxAttempts, ')
          ..write('nextRetryAt: $nextRetryAt, ')
          ..write('lastError: $lastError, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $PaginationMetaTableTable extends PaginationMetaTable
    with TableInfo<$PaginationMetaTableTable, PaginationMetaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaginationMetaTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalRemoteCountMeta = const VerificationMeta(
    'totalRemoteCount',
  );
  @override
  late final GeneratedColumn<int> totalRemoteCount = GeneratedColumn<int>(
    'total_remote_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastSyncedSkipMeta = const VerificationMeta(
    'lastSyncedSkip',
  );
  @override
  late final GeneratedColumn<int> lastSyncedSkip = GeneratedColumn<int>(
    'last_synced_skip',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hasMoreMeta = const VerificationMeta(
    'hasMore',
  );
  @override
  late final GeneratedColumn<bool> hasMore = GeneratedColumn<bool>(
    'has_more',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_more" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _lastRefreshAtMeta = const VerificationMeta(
    'lastRefreshAt',
  );
  @override
  late final GeneratedColumn<int> lastRefreshAt = GeneratedColumn<int>(
    'last_refresh_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    totalRemoteCount,
    lastSyncedSkip,
    hasMore,
    lastRefreshAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pagination_meta';
  @override
  VerificationContext validateIntegrity(
    Insertable<PaginationMetaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('total_remote_count')) {
      context.handle(
        _totalRemoteCountMeta,
        totalRemoteCount.isAcceptableOrUnknown(
          data['total_remote_count']!,
          _totalRemoteCountMeta,
        ),
      );
    }
    if (data.containsKey('last_synced_skip')) {
      context.handle(
        _lastSyncedSkipMeta,
        lastSyncedSkip.isAcceptableOrUnknown(
          data['last_synced_skip']!,
          _lastSyncedSkipMeta,
        ),
      );
    }
    if (data.containsKey('has_more')) {
      context.handle(
        _hasMoreMeta,
        hasMore.isAcceptableOrUnknown(data['has_more']!, _hasMoreMeta),
      );
    }
    if (data.containsKey('last_refresh_at')) {
      context.handle(
        _lastRefreshAtMeta,
        lastRefreshAt.isAcceptableOrUnknown(
          data['last_refresh_at']!,
          _lastRefreshAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PaginationMetaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PaginationMetaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      totalRemoteCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_remote_count'],
      )!,
      lastSyncedSkip: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_synced_skip'],
      )!,
      hasMore: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_more'],
      )!,
      lastRefreshAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_refresh_at'],
      ),
    );
  }

  @override
  $PaginationMetaTableTable createAlias(String alias) {
    return $PaginationMetaTableTable(attachedDatabase, alias);
  }
}

class PaginationMetaRow extends DataClass
    implements Insertable<PaginationMetaRow> {
  final int id;
  final int totalRemoteCount;
  final int lastSyncedSkip;
  final bool hasMore;
  final int? lastRefreshAt;
  const PaginationMetaRow({
    required this.id,
    required this.totalRemoteCount,
    required this.lastSyncedSkip,
    required this.hasMore,
    this.lastRefreshAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['total_remote_count'] = Variable<int>(totalRemoteCount);
    map['last_synced_skip'] = Variable<int>(lastSyncedSkip);
    map['has_more'] = Variable<bool>(hasMore);
    if (!nullToAbsent || lastRefreshAt != null) {
      map['last_refresh_at'] = Variable<int>(lastRefreshAt);
    }
    return map;
  }

  PaginationMetaTableCompanion toCompanion(bool nullToAbsent) {
    return PaginationMetaTableCompanion(
      id: Value(id),
      totalRemoteCount: Value(totalRemoteCount),
      lastSyncedSkip: Value(lastSyncedSkip),
      hasMore: Value(hasMore),
      lastRefreshAt: lastRefreshAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastRefreshAt),
    );
  }

  factory PaginationMetaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PaginationMetaRow(
      id: serializer.fromJson<int>(json['id']),
      totalRemoteCount: serializer.fromJson<int>(json['totalRemoteCount']),
      lastSyncedSkip: serializer.fromJson<int>(json['lastSyncedSkip']),
      hasMore: serializer.fromJson<bool>(json['hasMore']),
      lastRefreshAt: serializer.fromJson<int?>(json['lastRefreshAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'totalRemoteCount': serializer.toJson<int>(totalRemoteCount),
      'lastSyncedSkip': serializer.toJson<int>(lastSyncedSkip),
      'hasMore': serializer.toJson<bool>(hasMore),
      'lastRefreshAt': serializer.toJson<int?>(lastRefreshAt),
    };
  }

  PaginationMetaRow copyWith({
    int? id,
    int? totalRemoteCount,
    int? lastSyncedSkip,
    bool? hasMore,
    Value<int?> lastRefreshAt = const Value.absent(),
  }) => PaginationMetaRow(
    id: id ?? this.id,
    totalRemoteCount: totalRemoteCount ?? this.totalRemoteCount,
    lastSyncedSkip: lastSyncedSkip ?? this.lastSyncedSkip,
    hasMore: hasMore ?? this.hasMore,
    lastRefreshAt: lastRefreshAt.present
        ? lastRefreshAt.value
        : this.lastRefreshAt,
  );
  PaginationMetaRow copyWithCompanion(PaginationMetaTableCompanion data) {
    return PaginationMetaRow(
      id: data.id.present ? data.id.value : this.id,
      totalRemoteCount: data.totalRemoteCount.present
          ? data.totalRemoteCount.value
          : this.totalRemoteCount,
      lastSyncedSkip: data.lastSyncedSkip.present
          ? data.lastSyncedSkip.value
          : this.lastSyncedSkip,
      hasMore: data.hasMore.present ? data.hasMore.value : this.hasMore,
      lastRefreshAt: data.lastRefreshAt.present
          ? data.lastRefreshAt.value
          : this.lastRefreshAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PaginationMetaRow(')
          ..write('id: $id, ')
          ..write('totalRemoteCount: $totalRemoteCount, ')
          ..write('lastSyncedSkip: $lastSyncedSkip, ')
          ..write('hasMore: $hasMore, ')
          ..write('lastRefreshAt: $lastRefreshAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, totalRemoteCount, lastSyncedSkip, hasMore, lastRefreshAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PaginationMetaRow &&
          other.id == this.id &&
          other.totalRemoteCount == this.totalRemoteCount &&
          other.lastSyncedSkip == this.lastSyncedSkip &&
          other.hasMore == this.hasMore &&
          other.lastRefreshAt == this.lastRefreshAt);
}

class PaginationMetaTableCompanion extends UpdateCompanion<PaginationMetaRow> {
  final Value<int> id;
  final Value<int> totalRemoteCount;
  final Value<int> lastSyncedSkip;
  final Value<bool> hasMore;
  final Value<int?> lastRefreshAt;
  const PaginationMetaTableCompanion({
    this.id = const Value.absent(),
    this.totalRemoteCount = const Value.absent(),
    this.lastSyncedSkip = const Value.absent(),
    this.hasMore = const Value.absent(),
    this.lastRefreshAt = const Value.absent(),
  });
  PaginationMetaTableCompanion.insert({
    this.id = const Value.absent(),
    this.totalRemoteCount = const Value.absent(),
    this.lastSyncedSkip = const Value.absent(),
    this.hasMore = const Value.absent(),
    this.lastRefreshAt = const Value.absent(),
  });
  static Insertable<PaginationMetaRow> custom({
    Expression<int>? id,
    Expression<int>? totalRemoteCount,
    Expression<int>? lastSyncedSkip,
    Expression<bool>? hasMore,
    Expression<int>? lastRefreshAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (totalRemoteCount != null) 'total_remote_count': totalRemoteCount,
      if (lastSyncedSkip != null) 'last_synced_skip': lastSyncedSkip,
      if (hasMore != null) 'has_more': hasMore,
      if (lastRefreshAt != null) 'last_refresh_at': lastRefreshAt,
    });
  }

  PaginationMetaTableCompanion copyWith({
    Value<int>? id,
    Value<int>? totalRemoteCount,
    Value<int>? lastSyncedSkip,
    Value<bool>? hasMore,
    Value<int?>? lastRefreshAt,
  }) {
    return PaginationMetaTableCompanion(
      id: id ?? this.id,
      totalRemoteCount: totalRemoteCount ?? this.totalRemoteCount,
      lastSyncedSkip: lastSyncedSkip ?? this.lastSyncedSkip,
      hasMore: hasMore ?? this.hasMore,
      lastRefreshAt: lastRefreshAt ?? this.lastRefreshAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (totalRemoteCount.present) {
      map['total_remote_count'] = Variable<int>(totalRemoteCount.value);
    }
    if (lastSyncedSkip.present) {
      map['last_synced_skip'] = Variable<int>(lastSyncedSkip.value);
    }
    if (hasMore.present) {
      map['has_more'] = Variable<bool>(hasMore.value);
    }
    if (lastRefreshAt.present) {
      map['last_refresh_at'] = Variable<int>(lastRefreshAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaginationMetaTableCompanion(')
          ..write('id: $id, ')
          ..write('totalRemoteCount: $totalRemoteCount, ')
          ..write('lastSyncedSkip: $lastSyncedSkip, ')
          ..write('hasMore: $hasMore, ')
          ..write('lastRefreshAt: $lastRefreshAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ContactsTableTable contactsTable = $ContactsTableTable(this);
  late final $SyncQueueTableTable syncQueueTable = $SyncQueueTableTable(this);
  late final $PaginationMetaTableTable paginationMetaTable =
      $PaginationMetaTableTable(this);
  late final Index idxContactsFullNameLower = Index(
    'idx_contacts_full_name_lower',
    'CREATE INDEX idx_contacts_full_name_lower ON contacts (full_name_lower)',
  );
  late final Index idxContactsEmail = Index(
    'idx_contacts_email',
    'CREATE INDEX idx_contacts_email ON contacts (email)',
  );
  late final Index idxContactsSyncStatus = Index(
    'idx_contacts_sync_status',
    'CREATE INDEX idx_contacts_sync_status ON contacts (sync_status)',
  );
  late final Index idxContactsIsDeleted = Index(
    'idx_contacts_is_deleted',
    'CREATE INDEX idx_contacts_is_deleted ON contacts (is_deleted)',
  );
  late final Index idxContactsServerId = Index(
    'idx_contacts_server_id',
    'CREATE INDEX idx_contacts_server_id ON contacts (server_id)',
  );
  late final Index idxSyncQueueContact = Index(
    'idx_sync_queue_contact',
    'CREATE INDEX idx_sync_queue_contact ON sync_queue (contact_local_id)',
  );
  late final Index idxSyncQueueStatusRetry = Index(
    'idx_sync_queue_status_retry',
    'CREATE INDEX idx_sync_queue_status_retry ON sync_queue (status, next_retry_at)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    contactsTable,
    syncQueueTable,
    paginationMetaTable,
    idxContactsFullNameLower,
    idxContactsEmail,
    idxContactsSyncStatus,
    idxContactsIsDeleted,
    idxContactsServerId,
    idxSyncQueueContact,
    idxSyncQueueStatusRetry,
  ];
}

typedef $$ContactsTableTableCreateCompanionBuilder =
    ContactsTableCompanion Function({
      required String localId,
      Value<int?> serverId,
      required String firstName,
      Value<String> lastName,
      required String fullNameLower,
      Value<String> email,
      Value<String> phone,
      Value<String?> username,
      Value<int?> age,
      Value<String?> gender,
      Value<String?> birthDate,
      Value<String?> bloodGroup,
      Value<String?> imageUrl,
      Value<String?> university,
      Value<String?> companyName,
      Value<String?> companyTitle,
      Value<String?> companyDepartment,
      Value<String?> addressStreet,
      Value<String?> addressCity,
      Value<String?> addressState,
      Value<String?> addressPostalCode,
      Value<String?> addressCountry,
      Value<String> syncStatus,
      Value<String?> syncError,
      Value<bool> isDeleted,
      Value<bool> isLocalOnly,
      Value<int?> sortOrder,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$ContactsTableTableUpdateCompanionBuilder =
    ContactsTableCompanion Function({
      Value<String> localId,
      Value<int?> serverId,
      Value<String> firstName,
      Value<String> lastName,
      Value<String> fullNameLower,
      Value<String> email,
      Value<String> phone,
      Value<String?> username,
      Value<int?> age,
      Value<String?> gender,
      Value<String?> birthDate,
      Value<String?> bloodGroup,
      Value<String?> imageUrl,
      Value<String?> university,
      Value<String?> companyName,
      Value<String?> companyTitle,
      Value<String?> companyDepartment,
      Value<String?> addressStreet,
      Value<String?> addressCity,
      Value<String?> addressState,
      Value<String?> addressPostalCode,
      Value<String?> addressCountry,
      Value<String> syncStatus,
      Value<String?> syncError,
      Value<bool> isDeleted,
      Value<bool> isLocalOnly,
      Value<int?> sortOrder,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$ContactsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ContactsTableTable> {
  $$ContactsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get localId => $composableBuilder(
    column: $table.localId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullNameLower => $composableBuilder(
    column: $table.fullNameLower,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bloodGroup => $composableBuilder(
    column: $table.bloodGroup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get university => $composableBuilder(
    column: $table.university,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get companyName => $composableBuilder(
    column: $table.companyName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get companyTitle => $composableBuilder(
    column: $table.companyTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get companyDepartment => $composableBuilder(
    column: $table.companyDepartment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get addressStreet => $composableBuilder(
    column: $table.addressStreet,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get addressCity => $composableBuilder(
    column: $table.addressCity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get addressState => $composableBuilder(
    column: $table.addressState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get addressPostalCode => $composableBuilder(
    column: $table.addressPostalCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get addressCountry => $composableBuilder(
    column: $table.addressCountry,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncError => $composableBuilder(
    column: $table.syncError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isLocalOnly => $composableBuilder(
    column: $table.isLocalOnly,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ContactsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ContactsTableTable> {
  $$ContactsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get localId => $composableBuilder(
    column: $table.localId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverId => $composableBuilder(
    column: $table.serverId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullNameLower => $composableBuilder(
    column: $table.fullNameLower,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bloodGroup => $composableBuilder(
    column: $table.bloodGroup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get university => $composableBuilder(
    column: $table.university,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get companyName => $composableBuilder(
    column: $table.companyName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get companyTitle => $composableBuilder(
    column: $table.companyTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get companyDepartment => $composableBuilder(
    column: $table.companyDepartment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get addressStreet => $composableBuilder(
    column: $table.addressStreet,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get addressCity => $composableBuilder(
    column: $table.addressCity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get addressState => $composableBuilder(
    column: $table.addressState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get addressPostalCode => $composableBuilder(
    column: $table.addressPostalCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get addressCountry => $composableBuilder(
    column: $table.addressCountry,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncError => $composableBuilder(
    column: $table.syncError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isLocalOnly => $composableBuilder(
    column: $table.isLocalOnly,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ContactsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContactsTableTable> {
  $$ContactsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get localId =>
      $composableBuilder(column: $table.localId, builder: (column) => column);

  GeneratedColumn<int> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

  GeneratedColumn<String> get firstName =>
      $composableBuilder(column: $table.firstName, builder: (column) => column);

  GeneratedColumn<String> get lastName =>
      $composableBuilder(column: $table.lastName, builder: (column) => column);

  GeneratedColumn<String> get fullNameLower => $composableBuilder(
    column: $table.fullNameLower,
    builder: (column) => column,
  );

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<int> get age =>
      $composableBuilder(column: $table.age, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get birthDate =>
      $composableBuilder(column: $table.birthDate, builder: (column) => column);

  GeneratedColumn<String> get bloodGroup => $composableBuilder(
    column: $table.bloodGroup,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<String> get university => $composableBuilder(
    column: $table.university,
    builder: (column) => column,
  );

  GeneratedColumn<String> get companyName => $composableBuilder(
    column: $table.companyName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get companyTitle => $composableBuilder(
    column: $table.companyTitle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get companyDepartment => $composableBuilder(
    column: $table.companyDepartment,
    builder: (column) => column,
  );

  GeneratedColumn<String> get addressStreet => $composableBuilder(
    column: $table.addressStreet,
    builder: (column) => column,
  );

  GeneratedColumn<String> get addressCity => $composableBuilder(
    column: $table.addressCity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get addressState => $composableBuilder(
    column: $table.addressState,
    builder: (column) => column,
  );

  GeneratedColumn<String> get addressPostalCode => $composableBuilder(
    column: $table.addressPostalCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get addressCountry => $composableBuilder(
    column: $table.addressCountry,
    builder: (column) => column,
  );

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get syncError =>
      $composableBuilder(column: $table.syncError, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<bool> get isLocalOnly => $composableBuilder(
    column: $table.isLocalOnly,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ContactsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContactsTableTable,
          ContactRow,
          $$ContactsTableTableFilterComposer,
          $$ContactsTableTableOrderingComposer,
          $$ContactsTableTableAnnotationComposer,
          $$ContactsTableTableCreateCompanionBuilder,
          $$ContactsTableTableUpdateCompanionBuilder,
          (
            ContactRow,
            BaseReferences<_$AppDatabase, $ContactsTableTable, ContactRow>,
          ),
          ContactRow,
          PrefetchHooks Function()
        > {
  $$ContactsTableTableTableManager(_$AppDatabase db, $ContactsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContactsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContactsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContactsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> localId = const Value.absent(),
                Value<int?> serverId = const Value.absent(),
                Value<String> firstName = const Value.absent(),
                Value<String> lastName = const Value.absent(),
                Value<String> fullNameLower = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String?> username = const Value.absent(),
                Value<int?> age = const Value.absent(),
                Value<String?> gender = const Value.absent(),
                Value<String?> birthDate = const Value.absent(),
                Value<String?> bloodGroup = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<String?> university = const Value.absent(),
                Value<String?> companyName = const Value.absent(),
                Value<String?> companyTitle = const Value.absent(),
                Value<String?> companyDepartment = const Value.absent(),
                Value<String?> addressStreet = const Value.absent(),
                Value<String?> addressCity = const Value.absent(),
                Value<String?> addressState = const Value.absent(),
                Value<String?> addressPostalCode = const Value.absent(),
                Value<String?> addressCountry = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String?> syncError = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<bool> isLocalOnly = const Value.absent(),
                Value<int?> sortOrder = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContactsTableCompanion(
                localId: localId,
                serverId: serverId,
                firstName: firstName,
                lastName: lastName,
                fullNameLower: fullNameLower,
                email: email,
                phone: phone,
                username: username,
                age: age,
                gender: gender,
                birthDate: birthDate,
                bloodGroup: bloodGroup,
                imageUrl: imageUrl,
                university: university,
                companyName: companyName,
                companyTitle: companyTitle,
                companyDepartment: companyDepartment,
                addressStreet: addressStreet,
                addressCity: addressCity,
                addressState: addressState,
                addressPostalCode: addressPostalCode,
                addressCountry: addressCountry,
                syncStatus: syncStatus,
                syncError: syncError,
                isDeleted: isDeleted,
                isLocalOnly: isLocalOnly,
                sortOrder: sortOrder,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String localId,
                Value<int?> serverId = const Value.absent(),
                required String firstName,
                Value<String> lastName = const Value.absent(),
                required String fullNameLower,
                Value<String> email = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String?> username = const Value.absent(),
                Value<int?> age = const Value.absent(),
                Value<String?> gender = const Value.absent(),
                Value<String?> birthDate = const Value.absent(),
                Value<String?> bloodGroup = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<String?> university = const Value.absent(),
                Value<String?> companyName = const Value.absent(),
                Value<String?> companyTitle = const Value.absent(),
                Value<String?> companyDepartment = const Value.absent(),
                Value<String?> addressStreet = const Value.absent(),
                Value<String?> addressCity = const Value.absent(),
                Value<String?> addressState = const Value.absent(),
                Value<String?> addressPostalCode = const Value.absent(),
                Value<String?> addressCountry = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<String?> syncError = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<bool> isLocalOnly = const Value.absent(),
                Value<int?> sortOrder = const Value.absent(),
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ContactsTableCompanion.insert(
                localId: localId,
                serverId: serverId,
                firstName: firstName,
                lastName: lastName,
                fullNameLower: fullNameLower,
                email: email,
                phone: phone,
                username: username,
                age: age,
                gender: gender,
                birthDate: birthDate,
                bloodGroup: bloodGroup,
                imageUrl: imageUrl,
                university: university,
                companyName: companyName,
                companyTitle: companyTitle,
                companyDepartment: companyDepartment,
                addressStreet: addressStreet,
                addressCity: addressCity,
                addressState: addressState,
                addressPostalCode: addressPostalCode,
                addressCountry: addressCountry,
                syncStatus: syncStatus,
                syncError: syncError,
                isDeleted: isDeleted,
                isLocalOnly: isLocalOnly,
                sortOrder: sortOrder,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ContactsTableTable, ContactRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ContactsTableTable,
                    ContactRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ContactsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContactsTableTable,
      ContactRow,
      $$ContactsTableTableFilterComposer,
      $$ContactsTableTableOrderingComposer,
      $$ContactsTableTableAnnotationComposer,
      $$ContactsTableTableCreateCompanionBuilder,
      $$ContactsTableTableUpdateCompanionBuilder,
      (
        ContactRow,
        BaseReferences<_$AppDatabase, $ContactsTableTable, ContactRow>,
      ),
      ContactRow,
      PrefetchHooks Function()
    >;
typedef $$SyncQueueTableTableCreateCompanionBuilder =
    SyncQueueTableCompanion Function({
      Value<int> id,
      required String contactLocalId,
      required String operation,
      required String payloadJson,
      Value<int> attemptCount,
      Value<int> maxAttempts,
      Value<int?> nextRetryAt,
      Value<String?> lastError,
      Value<String> status,
      required int createdAt,
      required int updatedAt,
    });
typedef $$SyncQueueTableTableUpdateCompanionBuilder =
    SyncQueueTableCompanion Function({
      Value<int> id,
      Value<String> contactLocalId,
      Value<String> operation,
      Value<String> payloadJson,
      Value<int> attemptCount,
      Value<int> maxAttempts,
      Value<int?> nextRetryAt,
      Value<String?> lastError,
      Value<String> status,
      Value<int> createdAt,
      Value<int> updatedAt,
    });

class $$SyncQueueTableTableFilterComposer
    extends Composer<_$AppDatabase, $SyncQueueTableTable> {
  $$SyncQueueTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactLocalId => $composableBuilder(
    column: $table.contactLocalId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attemptCount => $composableBuilder(
    column: $table.attemptCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxAttempts => $composableBuilder(
    column: $table.maxAttempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncQueueTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncQueueTableTable> {
  $$SyncQueueTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactLocalId => $composableBuilder(
    column: $table.contactLocalId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attemptCount => $composableBuilder(
    column: $table.attemptCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxAttempts => $composableBuilder(
    column: $table.maxAttempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncQueueTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncQueueTableTable> {
  $$SyncQueueTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contactLocalId => $composableBuilder(
    column: $table.contactLocalId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get attemptCount => $composableBuilder(
    column: $table.attemptCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maxAttempts => $composableBuilder(
    column: $table.maxAttempts,
    builder: (column) => column,
  );

  GeneratedColumn<int> get nextRetryAt => $composableBuilder(
    column: $table.nextRetryAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SyncQueueTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncQueueTableTable,
          SyncQueueRow,
          $$SyncQueueTableTableFilterComposer,
          $$SyncQueueTableTableOrderingComposer,
          $$SyncQueueTableTableAnnotationComposer,
          $$SyncQueueTableTableCreateCompanionBuilder,
          $$SyncQueueTableTableUpdateCompanionBuilder,
          (
            SyncQueueRow,
            BaseReferences<_$AppDatabase, $SyncQueueTableTable, SyncQueueRow>,
          ),
          SyncQueueRow,
          PrefetchHooks Function()
        > {
  $$SyncQueueTableTableTableManager(
    _$AppDatabase db,
    $SyncQueueTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncQueueTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncQueueTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncQueueTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> contactLocalId = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> attemptCount = const Value.absent(),
                Value<int> maxAttempts = const Value.absent(),
                Value<int?> nextRetryAt = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
              }) => SyncQueueTableCompanion(
                id: id,
                contactLocalId: contactLocalId,
                operation: operation,
                payloadJson: payloadJson,
                attemptCount: attemptCount,
                maxAttempts: maxAttempts,
                nextRetryAt: nextRetryAt,
                lastError: lastError,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String contactLocalId,
                required String operation,
                required String payloadJson,
                Value<int> attemptCount = const Value.absent(),
                Value<int> maxAttempts = const Value.absent(),
                Value<int?> nextRetryAt = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<String> status = const Value.absent(),
                required int createdAt,
                required int updatedAt,
              }) => SyncQueueTableCompanion.insert(
                id: id,
                contactLocalId: contactLocalId,
                operation: operation,
                payloadJson: payloadJson,
                attemptCount: attemptCount,
                maxAttempts: maxAttempts,
                nextRetryAt: nextRetryAt,
                lastError: lastError,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncQueueTableTable, SyncQueueRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SyncQueueTableTable,
                    SyncQueueRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncQueueTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncQueueTableTable,
      SyncQueueRow,
      $$SyncQueueTableTableFilterComposer,
      $$SyncQueueTableTableOrderingComposer,
      $$SyncQueueTableTableAnnotationComposer,
      $$SyncQueueTableTableCreateCompanionBuilder,
      $$SyncQueueTableTableUpdateCompanionBuilder,
      (
        SyncQueueRow,
        BaseReferences<_$AppDatabase, $SyncQueueTableTable, SyncQueueRow>,
      ),
      SyncQueueRow,
      PrefetchHooks Function()
    >;
typedef $$PaginationMetaTableTableCreateCompanionBuilder =
    PaginationMetaTableCompanion Function({
      Value<int> id,
      Value<int> totalRemoteCount,
      Value<int> lastSyncedSkip,
      Value<bool> hasMore,
      Value<int?> lastRefreshAt,
    });
typedef $$PaginationMetaTableTableUpdateCompanionBuilder =
    PaginationMetaTableCompanion Function({
      Value<int> id,
      Value<int> totalRemoteCount,
      Value<int> lastSyncedSkip,
      Value<bool> hasMore,
      Value<int?> lastRefreshAt,
    });

class $$PaginationMetaTableTableFilterComposer
    extends Composer<_$AppDatabase, $PaginationMetaTableTable> {
  $$PaginationMetaTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalRemoteCount => $composableBuilder(
    column: $table.totalRemoteCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastSyncedSkip => $composableBuilder(
    column: $table.lastSyncedSkip,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasMore => $composableBuilder(
    column: $table.hasMore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastRefreshAt => $composableBuilder(
    column: $table.lastRefreshAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PaginationMetaTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PaginationMetaTableTable> {
  $$PaginationMetaTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalRemoteCount => $composableBuilder(
    column: $table.totalRemoteCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastSyncedSkip => $composableBuilder(
    column: $table.lastSyncedSkip,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasMore => $composableBuilder(
    column: $table.hasMore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastRefreshAt => $composableBuilder(
    column: $table.lastRefreshAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PaginationMetaTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaginationMetaTableTable> {
  $$PaginationMetaTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get totalRemoteCount => $composableBuilder(
    column: $table.totalRemoteCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastSyncedSkip => $composableBuilder(
    column: $table.lastSyncedSkip,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasMore =>
      $composableBuilder(column: $table.hasMore, builder: (column) => column);

  GeneratedColumn<int> get lastRefreshAt => $composableBuilder(
    column: $table.lastRefreshAt,
    builder: (column) => column,
  );
}

class $$PaginationMetaTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PaginationMetaTableTable,
          PaginationMetaRow,
          $$PaginationMetaTableTableFilterComposer,
          $$PaginationMetaTableTableOrderingComposer,
          $$PaginationMetaTableTableAnnotationComposer,
          $$PaginationMetaTableTableCreateCompanionBuilder,
          $$PaginationMetaTableTableUpdateCompanionBuilder,
          (
            PaginationMetaRow,
            BaseReferences<
              _$AppDatabase,
              $PaginationMetaTableTable,
              PaginationMetaRow
            >,
          ),
          PaginationMetaRow,
          PrefetchHooks Function()
        > {
  $$PaginationMetaTableTableTableManager(
    _$AppDatabase db,
    $PaginationMetaTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaginationMetaTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PaginationMetaTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PaginationMetaTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> totalRemoteCount = const Value.absent(),
                Value<int> lastSyncedSkip = const Value.absent(),
                Value<bool> hasMore = const Value.absent(),
                Value<int?> lastRefreshAt = const Value.absent(),
              }) => PaginationMetaTableCompanion(
                id: id,
                totalRemoteCount: totalRemoteCount,
                lastSyncedSkip: lastSyncedSkip,
                hasMore: hasMore,
                lastRefreshAt: lastRefreshAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> totalRemoteCount = const Value.absent(),
                Value<int> lastSyncedSkip = const Value.absent(),
                Value<bool> hasMore = const Value.absent(),
                Value<int?> lastRefreshAt = const Value.absent(),
              }) => PaginationMetaTableCompanion.insert(
                id: id,
                totalRemoteCount: totalRemoteCount,
                lastSyncedSkip: lastSyncedSkip,
                hasMore: hasMore,
                lastRefreshAt: lastRefreshAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PaginationMetaTableTable, PaginationMetaRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $PaginationMetaTableTable,
                    PaginationMetaRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PaginationMetaTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PaginationMetaTableTable,
      PaginationMetaRow,
      $$PaginationMetaTableTableFilterComposer,
      $$PaginationMetaTableTableOrderingComposer,
      $$PaginationMetaTableTableAnnotationComposer,
      $$PaginationMetaTableTableCreateCompanionBuilder,
      $$PaginationMetaTableTableUpdateCompanionBuilder,
      (
        PaginationMetaRow,
        BaseReferences<
          _$AppDatabase,
          $PaginationMetaTableTable,
          PaginationMetaRow
        >,
      ),
      PaginationMetaRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ContactsTableTableTableManager get contactsTable =>
      $$ContactsTableTableTableManager(_db, _db.contactsTable);
  $$SyncQueueTableTableTableManager get syncQueueTable =>
      $$SyncQueueTableTableTableManager(_db, _db.syncQueueTable);
  $$PaginationMetaTableTableTableManager get paginationMetaTable =>
      $$PaginationMetaTableTableTableManager(_db, _db.paginationMetaTable);
}
