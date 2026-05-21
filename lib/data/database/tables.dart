import 'package:drift/drift.dart';

class Animals extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().nullable()();
  TextColumn get tagId => text().unique()();
  TextColumn get species => text()(); // pig, cow, horse, dog, cat
  TextColumn get sex => text()(); // male, female
  DateTimeColumn get birthDate => dateTime().nullable()();
  TextColumn get breed => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

class Sessions extends Table {
  TextColumn get id => text()();
  TextColumn get animalId =>
      text().references(Animals, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get capturedAt => dateTime()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  TextColumn get irImagePath => text()();
  TextColumn get csvDataPath => text().nullable()();
  RealColumn get ambientTemp => real().nullable()();
  TextColumn get templateUsed => text().withDefault(const Constant('pig_side'))();
  TextColumn get templateTransform => text().nullable()(); // JSON matrix
  TextColumn get notes => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('draft'))(); // draft, complete

  @override
  Set<Column> get primaryKey => {id};
}

class RegionReadings extends Table {
  TextColumn get id => text()();
  TextColumn get sessionId =>
      text().references(Sessions, #id, onDelete: KeyAction.cascade)();
  TextColumn get regionName => text()();
  IntColumn get tempLevel => integer()(); // -3 to +3
  RealColumn get actualTemp => real().nullable()(); // °C if CSV provided
  TextColumn get fillColor => text()(); // hex color

  @override
  Set<Column> get primaryKey => {id};
}
