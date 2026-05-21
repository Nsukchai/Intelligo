// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $AnimalsTable extends Animals with TableInfo<$AnimalsTable, Animal> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnimalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tagIdMeta = const VerificationMeta('tagId');
  @override
  late final GeneratedColumn<String> tagId = GeneratedColumn<String>(
    'tag_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _speciesMeta = const VerificationMeta(
    'species',
  );
  @override
  late final GeneratedColumn<String> species = GeneratedColumn<String>(
    'species',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sexMeta = const VerificationMeta('sex');
  @override
  late final GeneratedColumn<String> sex = GeneratedColumn<String>(
    'sex',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _birthDateMeta = const VerificationMeta(
    'birthDate',
  );
  @override
  late final GeneratedColumn<DateTime> birthDate = GeneratedColumn<DateTime>(
    'birth_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _breedMeta = const VerificationMeta('breed');
  @override
  late final GeneratedColumn<String> breed = GeneratedColumn<String>(
    'breed',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    tagId,
    species,
    sex,
    birthDate,
    breed,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'animals';
  @override
  VerificationContext validateIntegrity(
    Insertable<Animal> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('tag_id')) {
      context.handle(
        _tagIdMeta,
        tagId.isAcceptableOrUnknown(data['tag_id']!, _tagIdMeta),
      );
    } else if (isInserting) {
      context.missing(_tagIdMeta);
    }
    if (data.containsKey('species')) {
      context.handle(
        _speciesMeta,
        species.isAcceptableOrUnknown(data['species']!, _speciesMeta),
      );
    } else if (isInserting) {
      context.missing(_speciesMeta);
    }
    if (data.containsKey('sex')) {
      context.handle(
        _sexMeta,
        sex.isAcceptableOrUnknown(data['sex']!, _sexMeta),
      );
    } else if (isInserting) {
      context.missing(_sexMeta);
    }
    if (data.containsKey('birth_date')) {
      context.handle(
        _birthDateMeta,
        birthDate.isAcceptableOrUnknown(data['birth_date']!, _birthDateMeta),
      );
    }
    if (data.containsKey('breed')) {
      context.handle(
        _breedMeta,
        breed.isAcceptableOrUnknown(data['breed']!, _breedMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Animal map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Animal(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      tagId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tag_id'],
      )!,
      species: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}species'],
      )!,
      sex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sex'],
      )!,
      birthDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}birth_date'],
      ),
      breed: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}breed'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AnimalsTable createAlias(String alias) {
    return $AnimalsTable(attachedDatabase, alias);
  }
}

class Animal extends DataClass implements Insertable<Animal> {
  final String id;
  final String? name;
  final String tagId;
  final String species;
  final String sex;
  final DateTime? birthDate;
  final String? breed;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Animal({
    required this.id,
    this.name,
    required this.tagId,
    required this.species,
    required this.sex,
    this.birthDate,
    this.breed,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    map['tag_id'] = Variable<String>(tagId);
    map['species'] = Variable<String>(species);
    map['sex'] = Variable<String>(sex);
    if (!nullToAbsent || birthDate != null) {
      map['birth_date'] = Variable<DateTime>(birthDate);
    }
    if (!nullToAbsent || breed != null) {
      map['breed'] = Variable<String>(breed);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AnimalsCompanion toCompanion(bool nullToAbsent) {
    return AnimalsCompanion(
      id: Value(id),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      tagId: Value(tagId),
      species: Value(species),
      sex: Value(sex),
      birthDate: birthDate == null && nullToAbsent
          ? const Value.absent()
          : Value(birthDate),
      breed: breed == null && nullToAbsent
          ? const Value.absent()
          : Value(breed),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Animal.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Animal(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String?>(json['name']),
      tagId: serializer.fromJson<String>(json['tagId']),
      species: serializer.fromJson<String>(json['species']),
      sex: serializer.fromJson<String>(json['sex']),
      birthDate: serializer.fromJson<DateTime?>(json['birthDate']),
      breed: serializer.fromJson<String?>(json['breed']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String?>(name),
      'tagId': serializer.toJson<String>(tagId),
      'species': serializer.toJson<String>(species),
      'sex': serializer.toJson<String>(sex),
      'birthDate': serializer.toJson<DateTime?>(birthDate),
      'breed': serializer.toJson<String?>(breed),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Animal copyWith({
    String? id,
    Value<String?> name = const Value.absent(),
    String? tagId,
    String? species,
    String? sex,
    Value<DateTime?> birthDate = const Value.absent(),
    Value<String?> breed = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Animal(
    id: id ?? this.id,
    name: name.present ? name.value : this.name,
    tagId: tagId ?? this.tagId,
    species: species ?? this.species,
    sex: sex ?? this.sex,
    birthDate: birthDate.present ? birthDate.value : this.birthDate,
    breed: breed.present ? breed.value : this.breed,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Animal copyWithCompanion(AnimalsCompanion data) {
    return Animal(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      tagId: data.tagId.present ? data.tagId.value : this.tagId,
      species: data.species.present ? data.species.value : this.species,
      sex: data.sex.present ? data.sex.value : this.sex,
      birthDate: data.birthDate.present ? data.birthDate.value : this.birthDate,
      breed: data.breed.present ? data.breed.value : this.breed,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Animal(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('tagId: $tagId, ')
          ..write('species: $species, ')
          ..write('sex: $sex, ')
          ..write('birthDate: $birthDate, ')
          ..write('breed: $breed, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    tagId,
    species,
    sex,
    birthDate,
    breed,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Animal &&
          other.id == this.id &&
          other.name == this.name &&
          other.tagId == this.tagId &&
          other.species == this.species &&
          other.sex == this.sex &&
          other.birthDate == this.birthDate &&
          other.breed == this.breed &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AnimalsCompanion extends UpdateCompanion<Animal> {
  final Value<String> id;
  final Value<String?> name;
  final Value<String> tagId;
  final Value<String> species;
  final Value<String> sex;
  final Value<DateTime?> birthDate;
  final Value<String?> breed;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const AnimalsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.tagId = const Value.absent(),
    this.species = const Value.absent(),
    this.sex = const Value.absent(),
    this.birthDate = const Value.absent(),
    this.breed = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AnimalsCompanion.insert({
    required String id,
    this.name = const Value.absent(),
    required String tagId,
    required String species,
    required String sex,
    this.birthDate = const Value.absent(),
    this.breed = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tagId = Value(tagId),
       species = Value(species),
       sex = Value(sex);
  static Insertable<Animal> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? tagId,
    Expression<String>? species,
    Expression<String>? sex,
    Expression<DateTime>? birthDate,
    Expression<String>? breed,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (tagId != null) 'tag_id': tagId,
      if (species != null) 'species': species,
      if (sex != null) 'sex': sex,
      if (birthDate != null) 'birth_date': birthDate,
      if (breed != null) 'breed': breed,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AnimalsCompanion copyWith({
    Value<String>? id,
    Value<String?>? name,
    Value<String>? tagId,
    Value<String>? species,
    Value<String>? sex,
    Value<DateTime?>? birthDate,
    Value<String?>? breed,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return AnimalsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      tagId: tagId ?? this.tagId,
      species: species ?? this.species,
      sex: sex ?? this.sex,
      birthDate: birthDate ?? this.birthDate,
      breed: breed ?? this.breed,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (tagId.present) {
      map['tag_id'] = Variable<String>(tagId.value);
    }
    if (species.present) {
      map['species'] = Variable<String>(species.value);
    }
    if (sex.present) {
      map['sex'] = Variable<String>(sex.value);
    }
    if (birthDate.present) {
      map['birth_date'] = Variable<DateTime>(birthDate.value);
    }
    if (breed.present) {
      map['breed'] = Variable<String>(breed.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnimalsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('tagId: $tagId, ')
          ..write('species: $species, ')
          ..write('sex: $sex, ')
          ..write('birthDate: $birthDate, ')
          ..write('breed: $breed, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SessionsTable extends Sessions with TableInfo<$SessionsTable, Session> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _animalIdMeta = const VerificationMeta(
    'animalId',
  );
  @override
  late final GeneratedColumn<String> animalId = GeneratedColumn<String>(
    'animal_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES animals (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _capturedAtMeta = const VerificationMeta(
    'capturedAt',
  );
  @override
  late final GeneratedColumn<DateTime> capturedAt = GeneratedColumn<DateTime>(
    'captured_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _irImagePathMeta = const VerificationMeta(
    'irImagePath',
  );
  @override
  late final GeneratedColumn<String> irImagePath = GeneratedColumn<String>(
    'ir_image_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _csvDataPathMeta = const VerificationMeta(
    'csvDataPath',
  );
  @override
  late final GeneratedColumn<String> csvDataPath = GeneratedColumn<String>(
    'csv_data_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ambientTempMeta = const VerificationMeta(
    'ambientTemp',
  );
  @override
  late final GeneratedColumn<double> ambientTemp = GeneratedColumn<double>(
    'ambient_temp',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _templateUsedMeta = const VerificationMeta(
    'templateUsed',
  );
  @override
  late final GeneratedColumn<String> templateUsed = GeneratedColumn<String>(
    'template_used',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pig_side'),
  );
  static const VerificationMeta _templateTransformMeta = const VerificationMeta(
    'templateTransform',
  );
  @override
  late final GeneratedColumn<String> templateTransform =
      GeneratedColumn<String>(
        'template_transform',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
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
    defaultValue: const Constant('draft'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    animalId,
    capturedAt,
    createdAt,
    updatedAt,
    irImagePath,
    csvDataPath,
    ambientTemp,
    templateUsed,
    templateTransform,
    notes,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Session> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('animal_id')) {
      context.handle(
        _animalIdMeta,
        animalId.isAcceptableOrUnknown(data['animal_id']!, _animalIdMeta),
      );
    } else if (isInserting) {
      context.missing(_animalIdMeta);
    }
    if (data.containsKey('captured_at')) {
      context.handle(
        _capturedAtMeta,
        capturedAt.isAcceptableOrUnknown(data['captured_at']!, _capturedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_capturedAtMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('ir_image_path')) {
      context.handle(
        _irImagePathMeta,
        irImagePath.isAcceptableOrUnknown(
          data['ir_image_path']!,
          _irImagePathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_irImagePathMeta);
    }
    if (data.containsKey('csv_data_path')) {
      context.handle(
        _csvDataPathMeta,
        csvDataPath.isAcceptableOrUnknown(
          data['csv_data_path']!,
          _csvDataPathMeta,
        ),
      );
    }
    if (data.containsKey('ambient_temp')) {
      context.handle(
        _ambientTempMeta,
        ambientTemp.isAcceptableOrUnknown(
          data['ambient_temp']!,
          _ambientTempMeta,
        ),
      );
    }
    if (data.containsKey('template_used')) {
      context.handle(
        _templateUsedMeta,
        templateUsed.isAcceptableOrUnknown(
          data['template_used']!,
          _templateUsedMeta,
        ),
      );
    }
    if (data.containsKey('template_transform')) {
      context.handle(
        _templateTransformMeta,
        templateTransform.isAcceptableOrUnknown(
          data['template_transform']!,
          _templateTransformMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Session map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Session(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      animalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}animal_id'],
      )!,
      capturedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}captured_at'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      irImagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ir_image_path'],
      )!,
      csvDataPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}csv_data_path'],
      ),
      ambientTemp: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ambient_temp'],
      ),
      templateUsed: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_used'],
      )!,
      templateTransform: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_transform'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $SessionsTable createAlias(String alias) {
    return $SessionsTable(attachedDatabase, alias);
  }
}

class Session extends DataClass implements Insertable<Session> {
  final String id;
  final String animalId;
  final DateTime capturedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String irImagePath;
  final String? csvDataPath;
  final double? ambientTemp;
  final String templateUsed;
  final String? templateTransform;
  final String? notes;
  final String status;
  const Session({
    required this.id,
    required this.animalId,
    required this.capturedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.irImagePath,
    this.csvDataPath,
    this.ambientTemp,
    required this.templateUsed,
    this.templateTransform,
    this.notes,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['animal_id'] = Variable<String>(animalId);
    map['captured_at'] = Variable<DateTime>(capturedAt);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['ir_image_path'] = Variable<String>(irImagePath);
    if (!nullToAbsent || csvDataPath != null) {
      map['csv_data_path'] = Variable<String>(csvDataPath);
    }
    if (!nullToAbsent || ambientTemp != null) {
      map['ambient_temp'] = Variable<double>(ambientTemp);
    }
    map['template_used'] = Variable<String>(templateUsed);
    if (!nullToAbsent || templateTransform != null) {
      map['template_transform'] = Variable<String>(templateTransform);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['status'] = Variable<String>(status);
    return map;
  }

  SessionsCompanion toCompanion(bool nullToAbsent) {
    return SessionsCompanion(
      id: Value(id),
      animalId: Value(animalId),
      capturedAt: Value(capturedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      irImagePath: Value(irImagePath),
      csvDataPath: csvDataPath == null && nullToAbsent
          ? const Value.absent()
          : Value(csvDataPath),
      ambientTemp: ambientTemp == null && nullToAbsent
          ? const Value.absent()
          : Value(ambientTemp),
      templateUsed: Value(templateUsed),
      templateTransform: templateTransform == null && nullToAbsent
          ? const Value.absent()
          : Value(templateTransform),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      status: Value(status),
    );
  }

  factory Session.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Session(
      id: serializer.fromJson<String>(json['id']),
      animalId: serializer.fromJson<String>(json['animalId']),
      capturedAt: serializer.fromJson<DateTime>(json['capturedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      irImagePath: serializer.fromJson<String>(json['irImagePath']),
      csvDataPath: serializer.fromJson<String?>(json['csvDataPath']),
      ambientTemp: serializer.fromJson<double?>(json['ambientTemp']),
      templateUsed: serializer.fromJson<String>(json['templateUsed']),
      templateTransform: serializer.fromJson<String?>(
        json['templateTransform'],
      ),
      notes: serializer.fromJson<String?>(json['notes']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'animalId': serializer.toJson<String>(animalId),
      'capturedAt': serializer.toJson<DateTime>(capturedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'irImagePath': serializer.toJson<String>(irImagePath),
      'csvDataPath': serializer.toJson<String?>(csvDataPath),
      'ambientTemp': serializer.toJson<double?>(ambientTemp),
      'templateUsed': serializer.toJson<String>(templateUsed),
      'templateTransform': serializer.toJson<String?>(templateTransform),
      'notes': serializer.toJson<String?>(notes),
      'status': serializer.toJson<String>(status),
    };
  }

  Session copyWith({
    String? id,
    String? animalId,
    DateTime? capturedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? irImagePath,
    Value<String?> csvDataPath = const Value.absent(),
    Value<double?> ambientTemp = const Value.absent(),
    String? templateUsed,
    Value<String?> templateTransform = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    String? status,
  }) => Session(
    id: id ?? this.id,
    animalId: animalId ?? this.animalId,
    capturedAt: capturedAt ?? this.capturedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    irImagePath: irImagePath ?? this.irImagePath,
    csvDataPath: csvDataPath.present ? csvDataPath.value : this.csvDataPath,
    ambientTemp: ambientTemp.present ? ambientTemp.value : this.ambientTemp,
    templateUsed: templateUsed ?? this.templateUsed,
    templateTransform: templateTransform.present
        ? templateTransform.value
        : this.templateTransform,
    notes: notes.present ? notes.value : this.notes,
    status: status ?? this.status,
  );
  Session copyWithCompanion(SessionsCompanion data) {
    return Session(
      id: data.id.present ? data.id.value : this.id,
      animalId: data.animalId.present ? data.animalId.value : this.animalId,
      capturedAt: data.capturedAt.present
          ? data.capturedAt.value
          : this.capturedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      irImagePath: data.irImagePath.present
          ? data.irImagePath.value
          : this.irImagePath,
      csvDataPath: data.csvDataPath.present
          ? data.csvDataPath.value
          : this.csvDataPath,
      ambientTemp: data.ambientTemp.present
          ? data.ambientTemp.value
          : this.ambientTemp,
      templateUsed: data.templateUsed.present
          ? data.templateUsed.value
          : this.templateUsed,
      templateTransform: data.templateTransform.present
          ? data.templateTransform.value
          : this.templateTransform,
      notes: data.notes.present ? data.notes.value : this.notes,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Session(')
          ..write('id: $id, ')
          ..write('animalId: $animalId, ')
          ..write('capturedAt: $capturedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('irImagePath: $irImagePath, ')
          ..write('csvDataPath: $csvDataPath, ')
          ..write('ambientTemp: $ambientTemp, ')
          ..write('templateUsed: $templateUsed, ')
          ..write('templateTransform: $templateTransform, ')
          ..write('notes: $notes, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    animalId,
    capturedAt,
    createdAt,
    updatedAt,
    irImagePath,
    csvDataPath,
    ambientTemp,
    templateUsed,
    templateTransform,
    notes,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Session &&
          other.id == this.id &&
          other.animalId == this.animalId &&
          other.capturedAt == this.capturedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.irImagePath == this.irImagePath &&
          other.csvDataPath == this.csvDataPath &&
          other.ambientTemp == this.ambientTemp &&
          other.templateUsed == this.templateUsed &&
          other.templateTransform == this.templateTransform &&
          other.notes == this.notes &&
          other.status == this.status);
}

class SessionsCompanion extends UpdateCompanion<Session> {
  final Value<String> id;
  final Value<String> animalId;
  final Value<DateTime> capturedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> irImagePath;
  final Value<String?> csvDataPath;
  final Value<double?> ambientTemp;
  final Value<String> templateUsed;
  final Value<String?> templateTransform;
  final Value<String?> notes;
  final Value<String> status;
  final Value<int> rowid;
  const SessionsCompanion({
    this.id = const Value.absent(),
    this.animalId = const Value.absent(),
    this.capturedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.irImagePath = const Value.absent(),
    this.csvDataPath = const Value.absent(),
    this.ambientTemp = const Value.absent(),
    this.templateUsed = const Value.absent(),
    this.templateTransform = const Value.absent(),
    this.notes = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessionsCompanion.insert({
    required String id,
    required String animalId,
    required DateTime capturedAt,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required String irImagePath,
    this.csvDataPath = const Value.absent(),
    this.ambientTemp = const Value.absent(),
    this.templateUsed = const Value.absent(),
    this.templateTransform = const Value.absent(),
    this.notes = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       animalId = Value(animalId),
       capturedAt = Value(capturedAt),
       irImagePath = Value(irImagePath);
  static Insertable<Session> custom({
    Expression<String>? id,
    Expression<String>? animalId,
    Expression<DateTime>? capturedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? irImagePath,
    Expression<String>? csvDataPath,
    Expression<double>? ambientTemp,
    Expression<String>? templateUsed,
    Expression<String>? templateTransform,
    Expression<String>? notes,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (animalId != null) 'animal_id': animalId,
      if (capturedAt != null) 'captured_at': capturedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (irImagePath != null) 'ir_image_path': irImagePath,
      if (csvDataPath != null) 'csv_data_path': csvDataPath,
      if (ambientTemp != null) 'ambient_temp': ambientTemp,
      if (templateUsed != null) 'template_used': templateUsed,
      if (templateTransform != null) 'template_transform': templateTransform,
      if (notes != null) 'notes': notes,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? animalId,
    Value<DateTime>? capturedAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? irImagePath,
    Value<String?>? csvDataPath,
    Value<double?>? ambientTemp,
    Value<String>? templateUsed,
    Value<String?>? templateTransform,
    Value<String?>? notes,
    Value<String>? status,
    Value<int>? rowid,
  }) {
    return SessionsCompanion(
      id: id ?? this.id,
      animalId: animalId ?? this.animalId,
      capturedAt: capturedAt ?? this.capturedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      irImagePath: irImagePath ?? this.irImagePath,
      csvDataPath: csvDataPath ?? this.csvDataPath,
      ambientTemp: ambientTemp ?? this.ambientTemp,
      templateUsed: templateUsed ?? this.templateUsed,
      templateTransform: templateTransform ?? this.templateTransform,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (animalId.present) {
      map['animal_id'] = Variable<String>(animalId.value);
    }
    if (capturedAt.present) {
      map['captured_at'] = Variable<DateTime>(capturedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (irImagePath.present) {
      map['ir_image_path'] = Variable<String>(irImagePath.value);
    }
    if (csvDataPath.present) {
      map['csv_data_path'] = Variable<String>(csvDataPath.value);
    }
    if (ambientTemp.present) {
      map['ambient_temp'] = Variable<double>(ambientTemp.value);
    }
    if (templateUsed.present) {
      map['template_used'] = Variable<String>(templateUsed.value);
    }
    if (templateTransform.present) {
      map['template_transform'] = Variable<String>(templateTransform.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionsCompanion(')
          ..write('id: $id, ')
          ..write('animalId: $animalId, ')
          ..write('capturedAt: $capturedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('irImagePath: $irImagePath, ')
          ..write('csvDataPath: $csvDataPath, ')
          ..write('ambientTemp: $ambientTemp, ')
          ..write('templateUsed: $templateUsed, ')
          ..write('templateTransform: $templateTransform, ')
          ..write('notes: $notes, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RegionReadingsTable extends RegionReadings
    with TableInfo<$RegionReadingsTable, RegionReading> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RegionReadingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sessions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _regionNameMeta = const VerificationMeta(
    'regionName',
  );
  @override
  late final GeneratedColumn<String> regionName = GeneratedColumn<String>(
    'region_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tempLevelMeta = const VerificationMeta(
    'tempLevel',
  );
  @override
  late final GeneratedColumn<int> tempLevel = GeneratedColumn<int>(
    'temp_level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualTempMeta = const VerificationMeta(
    'actualTemp',
  );
  @override
  late final GeneratedColumn<double> actualTemp = GeneratedColumn<double>(
    'actual_temp',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fillColorMeta = const VerificationMeta(
    'fillColor',
  );
  @override
  late final GeneratedColumn<String> fillColor = GeneratedColumn<String>(
    'fill_color',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    regionName,
    tempLevel,
    actualTemp,
    fillColor,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'region_readings';
  @override
  VerificationContext validateIntegrity(
    Insertable<RegionReading> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('region_name')) {
      context.handle(
        _regionNameMeta,
        regionName.isAcceptableOrUnknown(data['region_name']!, _regionNameMeta),
      );
    } else if (isInserting) {
      context.missing(_regionNameMeta);
    }
    if (data.containsKey('temp_level')) {
      context.handle(
        _tempLevelMeta,
        tempLevel.isAcceptableOrUnknown(data['temp_level']!, _tempLevelMeta),
      );
    } else if (isInserting) {
      context.missing(_tempLevelMeta);
    }
    if (data.containsKey('actual_temp')) {
      context.handle(
        _actualTempMeta,
        actualTemp.isAcceptableOrUnknown(data['actual_temp']!, _actualTempMeta),
      );
    }
    if (data.containsKey('fill_color')) {
      context.handle(
        _fillColorMeta,
        fillColor.isAcceptableOrUnknown(data['fill_color']!, _fillColorMeta),
      );
    } else if (isInserting) {
      context.missing(_fillColorMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RegionReading map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RegionReading(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      regionName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}region_name'],
      )!,
      tempLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}temp_level'],
      )!,
      actualTemp: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}actual_temp'],
      ),
      fillColor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fill_color'],
      )!,
    );
  }

  @override
  $RegionReadingsTable createAlias(String alias) {
    return $RegionReadingsTable(attachedDatabase, alias);
  }
}

class RegionReading extends DataClass implements Insertable<RegionReading> {
  final String id;
  final String sessionId;
  final String regionName;
  final int tempLevel;
  final double? actualTemp;
  final String fillColor;
  const RegionReading({
    required this.id,
    required this.sessionId,
    required this.regionName,
    required this.tempLevel,
    this.actualTemp,
    required this.fillColor,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['region_name'] = Variable<String>(regionName);
    map['temp_level'] = Variable<int>(tempLevel);
    if (!nullToAbsent || actualTemp != null) {
      map['actual_temp'] = Variable<double>(actualTemp);
    }
    map['fill_color'] = Variable<String>(fillColor);
    return map;
  }

  RegionReadingsCompanion toCompanion(bool nullToAbsent) {
    return RegionReadingsCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      regionName: Value(regionName),
      tempLevel: Value(tempLevel),
      actualTemp: actualTemp == null && nullToAbsent
          ? const Value.absent()
          : Value(actualTemp),
      fillColor: Value(fillColor),
    );
  }

  factory RegionReading.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RegionReading(
      id: serializer.fromJson<String>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      regionName: serializer.fromJson<String>(json['regionName']),
      tempLevel: serializer.fromJson<int>(json['tempLevel']),
      actualTemp: serializer.fromJson<double?>(json['actualTemp']),
      fillColor: serializer.fromJson<String>(json['fillColor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'regionName': serializer.toJson<String>(regionName),
      'tempLevel': serializer.toJson<int>(tempLevel),
      'actualTemp': serializer.toJson<double?>(actualTemp),
      'fillColor': serializer.toJson<String>(fillColor),
    };
  }

  RegionReading copyWith({
    String? id,
    String? sessionId,
    String? regionName,
    int? tempLevel,
    Value<double?> actualTemp = const Value.absent(),
    String? fillColor,
  }) => RegionReading(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    regionName: regionName ?? this.regionName,
    tempLevel: tempLevel ?? this.tempLevel,
    actualTemp: actualTemp.present ? actualTemp.value : this.actualTemp,
    fillColor: fillColor ?? this.fillColor,
  );
  RegionReading copyWithCompanion(RegionReadingsCompanion data) {
    return RegionReading(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      regionName: data.regionName.present
          ? data.regionName.value
          : this.regionName,
      tempLevel: data.tempLevel.present ? data.tempLevel.value : this.tempLevel,
      actualTemp: data.actualTemp.present
          ? data.actualTemp.value
          : this.actualTemp,
      fillColor: data.fillColor.present ? data.fillColor.value : this.fillColor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RegionReading(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('regionName: $regionName, ')
          ..write('tempLevel: $tempLevel, ')
          ..write('actualTemp: $actualTemp, ')
          ..write('fillColor: $fillColor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, sessionId, regionName, tempLevel, actualTemp, fillColor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RegionReading &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.regionName == this.regionName &&
          other.tempLevel == this.tempLevel &&
          other.actualTemp == this.actualTemp &&
          other.fillColor == this.fillColor);
}

class RegionReadingsCompanion extends UpdateCompanion<RegionReading> {
  final Value<String> id;
  final Value<String> sessionId;
  final Value<String> regionName;
  final Value<int> tempLevel;
  final Value<double?> actualTemp;
  final Value<String> fillColor;
  final Value<int> rowid;
  const RegionReadingsCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.regionName = const Value.absent(),
    this.tempLevel = const Value.absent(),
    this.actualTemp = const Value.absent(),
    this.fillColor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RegionReadingsCompanion.insert({
    required String id,
    required String sessionId,
    required String regionName,
    required int tempLevel,
    this.actualTemp = const Value.absent(),
    required String fillColor,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sessionId = Value(sessionId),
       regionName = Value(regionName),
       tempLevel = Value(tempLevel),
       fillColor = Value(fillColor);
  static Insertable<RegionReading> custom({
    Expression<String>? id,
    Expression<String>? sessionId,
    Expression<String>? regionName,
    Expression<int>? tempLevel,
    Expression<double>? actualTemp,
    Expression<String>? fillColor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (regionName != null) 'region_name': regionName,
      if (tempLevel != null) 'temp_level': tempLevel,
      if (actualTemp != null) 'actual_temp': actualTemp,
      if (fillColor != null) 'fill_color': fillColor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RegionReadingsCompanion copyWith({
    Value<String>? id,
    Value<String>? sessionId,
    Value<String>? regionName,
    Value<int>? tempLevel,
    Value<double?>? actualTemp,
    Value<String>? fillColor,
    Value<int>? rowid,
  }) {
    return RegionReadingsCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      regionName: regionName ?? this.regionName,
      tempLevel: tempLevel ?? this.tempLevel,
      actualTemp: actualTemp ?? this.actualTemp,
      fillColor: fillColor ?? this.fillColor,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (regionName.present) {
      map['region_name'] = Variable<String>(regionName.value);
    }
    if (tempLevel.present) {
      map['temp_level'] = Variable<int>(tempLevel.value);
    }
    if (actualTemp.present) {
      map['actual_temp'] = Variable<double>(actualTemp.value);
    }
    if (fillColor.present) {
      map['fill_color'] = Variable<String>(fillColor.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RegionReadingsCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('regionName: $regionName, ')
          ..write('tempLevel: $tempLevel, ')
          ..write('actualTemp: $actualTemp, ')
          ..write('fillColor: $fillColor, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AnimalsTable animals = $AnimalsTable(this);
  late final $SessionsTable sessions = $SessionsTable(this);
  late final $RegionReadingsTable regionReadings = $RegionReadingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    animals,
    sessions,
    regionReadings,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'animals',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sessions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('region_readings', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$AnimalsTableCreateCompanionBuilder =
    AnimalsCompanion Function({
      required String id,
      Value<String?> name,
      required String tagId,
      required String species,
      required String sex,
      Value<DateTime?> birthDate,
      Value<String?> breed,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$AnimalsTableUpdateCompanionBuilder =
    AnimalsCompanion Function({
      Value<String> id,
      Value<String?> name,
      Value<String> tagId,
      Value<String> species,
      Value<String> sex,
      Value<DateTime?> birthDate,
      Value<String?> breed,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$AnimalsTableReferences
    extends BaseReferences<_$AppDatabase, $AnimalsTable, Animal> {
  $$AnimalsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SessionsTable, List<Session>> _sessionsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.sessions,
    aliasName: $_aliasNameGenerator(db.animals.id, db.sessions.animalId),
  );

  $$SessionsTableProcessedTableManager get sessionsRefs {
    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.animalId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AnimalsTableFilterComposer
    extends Composer<_$AppDatabase, $AnimalsTable> {
  $$AnimalsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tagId => $composableBuilder(
    column: $table.tagId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get species => $composableBuilder(
    column: $table.species,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sex => $composableBuilder(
    column: $table.sex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get breed => $composableBuilder(
    column: $table.breed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> sessionsRefs(
    Expression<bool> Function($$SessionsTableFilterComposer f) f,
  ) {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.animalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AnimalsTableOrderingComposer
    extends Composer<_$AppDatabase, $AnimalsTable> {
  $$AnimalsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tagId => $composableBuilder(
    column: $table.tagId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get species => $composableBuilder(
    column: $table.species,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sex => $composableBuilder(
    column: $table.sex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get breed => $composableBuilder(
    column: $table.breed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AnimalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AnimalsTable> {
  $$AnimalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get tagId =>
      $composableBuilder(column: $table.tagId, builder: (column) => column);

  GeneratedColumn<String> get species =>
      $composableBuilder(column: $table.species, builder: (column) => column);

  GeneratedColumn<String> get sex =>
      $composableBuilder(column: $table.sex, builder: (column) => column);

  GeneratedColumn<DateTime> get birthDate =>
      $composableBuilder(column: $table.birthDate, builder: (column) => column);

  GeneratedColumn<String> get breed =>
      $composableBuilder(column: $table.breed, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> sessionsRefs<T extends Object>(
    Expression<T> Function($$SessionsTableAnnotationComposer a) f,
  ) {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.animalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AnimalsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AnimalsTable,
          Animal,
          $$AnimalsTableFilterComposer,
          $$AnimalsTableOrderingComposer,
          $$AnimalsTableAnnotationComposer,
          $$AnimalsTableCreateCompanionBuilder,
          $$AnimalsTableUpdateCompanionBuilder,
          (Animal, $$AnimalsTableReferences),
          Animal,
          PrefetchHooks Function({bool sessionsRefs})
        > {
  $$AnimalsTableTableManager(_$AppDatabase db, $AnimalsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AnimalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AnimalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AnimalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String> tagId = const Value.absent(),
                Value<String> species = const Value.absent(),
                Value<String> sex = const Value.absent(),
                Value<DateTime?> birthDate = const Value.absent(),
                Value<String?> breed = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AnimalsCompanion(
                id: id,
                name: name,
                tagId: tagId,
                species: species,
                sex: sex,
                birthDate: birthDate,
                breed: breed,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> name = const Value.absent(),
                required String tagId,
                required String species,
                required String sex,
                Value<DateTime?> birthDate = const Value.absent(),
                Value<String?> breed = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AnimalsCompanion.insert(
                id: id,
                name: name,
                tagId: tagId,
                species: species,
                sex: sex,
                birthDate: birthDate,
                breed: breed,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AnimalsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (sessionsRefs) db.sessions],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (sessionsRefs)
                    await $_getPrefetchedData<Animal, $AnimalsTable, Session>(
                      currentTable: table,
                      referencedTable: $$AnimalsTableReferences
                          ._sessionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$AnimalsTableReferences(db, table, p0).sessionsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.animalId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$AnimalsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AnimalsTable,
      Animal,
      $$AnimalsTableFilterComposer,
      $$AnimalsTableOrderingComposer,
      $$AnimalsTableAnnotationComposer,
      $$AnimalsTableCreateCompanionBuilder,
      $$AnimalsTableUpdateCompanionBuilder,
      (Animal, $$AnimalsTableReferences),
      Animal,
      PrefetchHooks Function({bool sessionsRefs})
    >;
typedef $$SessionsTableCreateCompanionBuilder =
    SessionsCompanion Function({
      required String id,
      required String animalId,
      required DateTime capturedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      required String irImagePath,
      Value<String?> csvDataPath,
      Value<double?> ambientTemp,
      Value<String> templateUsed,
      Value<String?> templateTransform,
      Value<String?> notes,
      Value<String> status,
      Value<int> rowid,
    });
typedef $$SessionsTableUpdateCompanionBuilder =
    SessionsCompanion Function({
      Value<String> id,
      Value<String> animalId,
      Value<DateTime> capturedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String> irImagePath,
      Value<String?> csvDataPath,
      Value<double?> ambientTemp,
      Value<String> templateUsed,
      Value<String?> templateTransform,
      Value<String?> notes,
      Value<String> status,
      Value<int> rowid,
    });

final class $$SessionsTableReferences
    extends BaseReferences<_$AppDatabase, $SessionsTable, Session> {
  $$SessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AnimalsTable _animalIdTable(_$AppDatabase db) => db.animals
      .createAlias($_aliasNameGenerator(db.sessions.animalId, db.animals.id));

  $$AnimalsTableProcessedTableManager get animalId {
    final $_column = $_itemColumn<String>('animal_id')!;

    final manager = $$AnimalsTableTableManager(
      $_db,
      $_db.animals,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_animalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$RegionReadingsTable, List<RegionReading>>
  _regionReadingsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.regionReadings,
    aliasName: $_aliasNameGenerator(
      db.sessions.id,
      db.regionReadings.sessionId,
    ),
  );

  $$RegionReadingsTableProcessedTableManager get regionReadingsRefs {
    final manager = $$RegionReadingsTableTableManager(
      $_db,
      $_db.regionReadings,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_regionReadingsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SessionsTableFilterComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get irImagePath => $composableBuilder(
    column: $table.irImagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get csvDataPath => $composableBuilder(
    column: $table.csvDataPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ambientTemp => $composableBuilder(
    column: $table.ambientTemp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get templateUsed => $composableBuilder(
    column: $table.templateUsed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get templateTransform => $composableBuilder(
    column: $table.templateTransform,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  $$AnimalsTableFilterComposer get animalId {
    final $$AnimalsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.animalId,
      referencedTable: $db.animals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnimalsTableFilterComposer(
            $db: $db,
            $table: $db.animals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> regionReadingsRefs(
    Expression<bool> Function($$RegionReadingsTableFilterComposer f) f,
  ) {
    final $$RegionReadingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.regionReadings,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RegionReadingsTableFilterComposer(
            $db: $db,
            $table: $db.regionReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get irImagePath => $composableBuilder(
    column: $table.irImagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get csvDataPath => $composableBuilder(
    column: $table.csvDataPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ambientTemp => $composableBuilder(
    column: $table.ambientTemp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get templateUsed => $composableBuilder(
    column: $table.templateUsed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get templateTransform => $composableBuilder(
    column: $table.templateTransform,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $$AnimalsTableOrderingComposer get animalId {
    final $$AnimalsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.animalId,
      referencedTable: $db.animals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnimalsTableOrderingComposer(
            $db: $db,
            $table: $db.animals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get irImagePath => $composableBuilder(
    column: $table.irImagePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get csvDataPath => $composableBuilder(
    column: $table.csvDataPath,
    builder: (column) => column,
  );

  GeneratedColumn<double> get ambientTemp => $composableBuilder(
    column: $table.ambientTemp,
    builder: (column) => column,
  );

  GeneratedColumn<String> get templateUsed => $composableBuilder(
    column: $table.templateUsed,
    builder: (column) => column,
  );

  GeneratedColumn<String> get templateTransform => $composableBuilder(
    column: $table.templateTransform,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$AnimalsTableAnnotationComposer get animalId {
    final $$AnimalsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.animalId,
      referencedTable: $db.animals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnimalsTableAnnotationComposer(
            $db: $db,
            $table: $db.animals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> regionReadingsRefs<T extends Object>(
    Expression<T> Function($$RegionReadingsTableAnnotationComposer a) f,
  ) {
    final $$RegionReadingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.regionReadings,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RegionReadingsTableAnnotationComposer(
            $db: $db,
            $table: $db.regionReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SessionsTable,
          Session,
          $$SessionsTableFilterComposer,
          $$SessionsTableOrderingComposer,
          $$SessionsTableAnnotationComposer,
          $$SessionsTableCreateCompanionBuilder,
          $$SessionsTableUpdateCompanionBuilder,
          (Session, $$SessionsTableReferences),
          Session,
          PrefetchHooks Function({bool animalId, bool regionReadingsRefs})
        > {
  $$SessionsTableTableManager(_$AppDatabase db, $SessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> animalId = const Value.absent(),
                Value<DateTime> capturedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> irImagePath = const Value.absent(),
                Value<String?> csvDataPath = const Value.absent(),
                Value<double?> ambientTemp = const Value.absent(),
                Value<String> templateUsed = const Value.absent(),
                Value<String?> templateTransform = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion(
                id: id,
                animalId: animalId,
                capturedAt: capturedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                irImagePath: irImagePath,
                csvDataPath: csvDataPath,
                ambientTemp: ambientTemp,
                templateUsed: templateUsed,
                templateTransform: templateTransform,
                notes: notes,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String animalId,
                required DateTime capturedAt,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                required String irImagePath,
                Value<String?> csvDataPath = const Value.absent(),
                Value<double?> ambientTemp = const Value.absent(),
                Value<String> templateUsed = const Value.absent(),
                Value<String?> templateTransform = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion.insert(
                id: id,
                animalId: animalId,
                capturedAt: capturedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                irImagePath: irImagePath,
                csvDataPath: csvDataPath,
                ambientTemp: ambientTemp,
                templateUsed: templateUsed,
                templateTransform: templateTransform,
                notes: notes,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({animalId = false, regionReadingsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (regionReadingsRefs) db.regionReadings,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (animalId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.animalId,
                                    referencedTable: $$SessionsTableReferences
                                        ._animalIdTable(db),
                                    referencedColumn: $$SessionsTableReferences
                                        ._animalIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (regionReadingsRefs)
                        await $_getPrefetchedData<
                          Session,
                          $SessionsTable,
                          RegionReading
                        >(
                          currentTable: table,
                          referencedTable: $$SessionsTableReferences
                              ._regionReadingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).regionReadingsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sessionId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SessionsTable,
      Session,
      $$SessionsTableFilterComposer,
      $$SessionsTableOrderingComposer,
      $$SessionsTableAnnotationComposer,
      $$SessionsTableCreateCompanionBuilder,
      $$SessionsTableUpdateCompanionBuilder,
      (Session, $$SessionsTableReferences),
      Session,
      PrefetchHooks Function({bool animalId, bool regionReadingsRefs})
    >;
typedef $$RegionReadingsTableCreateCompanionBuilder =
    RegionReadingsCompanion Function({
      required String id,
      required String sessionId,
      required String regionName,
      required int tempLevel,
      Value<double?> actualTemp,
      required String fillColor,
      Value<int> rowid,
    });
typedef $$RegionReadingsTableUpdateCompanionBuilder =
    RegionReadingsCompanion Function({
      Value<String> id,
      Value<String> sessionId,
      Value<String> regionName,
      Value<int> tempLevel,
      Value<double?> actualTemp,
      Value<String> fillColor,
      Value<int> rowid,
    });

final class $$RegionReadingsTableReferences
    extends BaseReferences<_$AppDatabase, $RegionReadingsTable, RegionReading> {
  $$RegionReadingsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SessionsTable _sessionIdTable(_$AppDatabase db) =>
      db.sessions.createAlias(
        $_aliasNameGenerator(db.regionReadings.sessionId, db.sessions.id),
      );

  $$SessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RegionReadingsTableFilterComposer
    extends Composer<_$AppDatabase, $RegionReadingsTable> {
  $$RegionReadingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get regionName => $composableBuilder(
    column: $table.regionName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tempLevel => $composableBuilder(
    column: $table.tempLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get actualTemp => $composableBuilder(
    column: $table.actualTemp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fillColor => $composableBuilder(
    column: $table.fillColor,
    builder: (column) => ColumnFilters(column),
  );

  $$SessionsTableFilterComposer get sessionId {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RegionReadingsTableOrderingComposer
    extends Composer<_$AppDatabase, $RegionReadingsTable> {
  $$RegionReadingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get regionName => $composableBuilder(
    column: $table.regionName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tempLevel => $composableBuilder(
    column: $table.tempLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get actualTemp => $composableBuilder(
    column: $table.actualTemp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fillColor => $composableBuilder(
    column: $table.fillColor,
    builder: (column) => ColumnOrderings(column),
  );

  $$SessionsTableOrderingComposer get sessionId {
    final $$SessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableOrderingComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RegionReadingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RegionReadingsTable> {
  $$RegionReadingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get regionName => $composableBuilder(
    column: $table.regionName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get tempLevel =>
      $composableBuilder(column: $table.tempLevel, builder: (column) => column);

  GeneratedColumn<double> get actualTemp => $composableBuilder(
    column: $table.actualTemp,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fillColor =>
      $composableBuilder(column: $table.fillColor, builder: (column) => column);

  $$SessionsTableAnnotationComposer get sessionId {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RegionReadingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RegionReadingsTable,
          RegionReading,
          $$RegionReadingsTableFilterComposer,
          $$RegionReadingsTableOrderingComposer,
          $$RegionReadingsTableAnnotationComposer,
          $$RegionReadingsTableCreateCompanionBuilder,
          $$RegionReadingsTableUpdateCompanionBuilder,
          (RegionReading, $$RegionReadingsTableReferences),
          RegionReading,
          PrefetchHooks Function({bool sessionId})
        > {
  $$RegionReadingsTableTableManager(
    _$AppDatabase db,
    $RegionReadingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RegionReadingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RegionReadingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RegionReadingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> regionName = const Value.absent(),
                Value<int> tempLevel = const Value.absent(),
                Value<double?> actualTemp = const Value.absent(),
                Value<String> fillColor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RegionReadingsCompanion(
                id: id,
                sessionId: sessionId,
                regionName: regionName,
                tempLevel: tempLevel,
                actualTemp: actualTemp,
                fillColor: fillColor,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sessionId,
                required String regionName,
                required int tempLevel,
                Value<double?> actualTemp = const Value.absent(),
                required String fillColor,
                Value<int> rowid = const Value.absent(),
              }) => RegionReadingsCompanion.insert(
                id: id,
                sessionId: sessionId,
                regionName: regionName,
                tempLevel: tempLevel,
                actualTemp: actualTemp,
                fillColor: fillColor,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RegionReadingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sessionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sessionId,
                                referencedTable: $$RegionReadingsTableReferences
                                    ._sessionIdTable(db),
                                referencedColumn:
                                    $$RegionReadingsTableReferences
                                        ._sessionIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RegionReadingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RegionReadingsTable,
      RegionReading,
      $$RegionReadingsTableFilterComposer,
      $$RegionReadingsTableOrderingComposer,
      $$RegionReadingsTableAnnotationComposer,
      $$RegionReadingsTableCreateCompanionBuilder,
      $$RegionReadingsTableUpdateCompanionBuilder,
      (RegionReading, $$RegionReadingsTableReferences),
      RegionReading,
      PrefetchHooks Function({bool sessionId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AnimalsTableTableManager get animals =>
      $$AnimalsTableTableManager(_db, _db.animals);
  $$SessionsTableTableManager get sessions =>
      $$SessionsTableTableManager(_db, _db.sessions);
  $$RegionReadingsTableTableManager get regionReadings =>
      $$RegionReadingsTableTableManager(_db, _db.regionReadings);
}
