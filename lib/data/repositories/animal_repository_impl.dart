import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/animal_entity.dart';
import '../../domain/repositories/animal_repository.dart';
import '../database/app_database.dart';

class AnimalRepositoryImpl implements AnimalRepository {
  AnimalRepositoryImpl(this._db);

  final AppDatabase _db;
  final _uuid = const Uuid();

  @override
  Future<List<AnimalEntity>> getAll() async {
    final rows = await _db.select(_db.animals).get();
    return rows.map(_toEntity).toList();
  }

  @override
  Future<AnimalEntity?> getById(String id) async {
    final row = await (_db.select(_db.animals)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : _toEntity(row);
  }

  @override
  Future<AnimalEntity?> getByTagId(String tagId) async {
    final row = await (_db.select(_db.animals)
          ..where((t) => t.tagId.equals(tagId)))
        .getSingleOrNull();
    return row == null ? null : _toEntity(row);
  }

  @override
  Future<String> save(AnimalEntity animal) async {
    final id = _uuid.v4();
    await _db.into(_db.animals).insert(
          AnimalsCompanion.insert(
            id: id,
            name: Value(animal.name),
            tagId: animal.tagId,
            species: animal.species,
            sex: animal.sex,
            birthDate: Value(animal.birthDate),
            breed: Value(animal.breed),
            notes: Value(animal.notes),
          ),
        );
    return id;
  }

  @override
  Future<void> update(AnimalEntity animal) async {
    await (_db.update(_db.animals)..where((t) => t.id.equals(animal.id)))
        .write(
      AnimalsCompanion(
        name: Value(animal.name),
        tagId: Value(animal.tagId),
        species: Value(animal.species),
        sex: Value(animal.sex),
        birthDate: Value(animal.birthDate),
        breed: Value(animal.breed),
        notes: Value(animal.notes),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  @override
  Future<void> delete(String id) async {
    await (_db.delete(_db.animals)..where((t) => t.id.equals(id))).go();
  }

  AnimalEntity _toEntity(Animal row) => AnimalEntity(
        id: row.id,
        name: row.name,
        tagId: row.tagId,
        species: row.species,
        sex: row.sex,
        birthDate: row.birthDate,
        breed: row.breed,
        notes: row.notes,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
      );
}
