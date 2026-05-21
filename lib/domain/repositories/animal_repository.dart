import '../entities/animal_entity.dart';

abstract interface class AnimalRepository {
  Future<List<AnimalEntity>> getAll();
  Future<AnimalEntity?> getById(String id);
  Future<AnimalEntity?> getByTagId(String tagId);
  Future<String> save(AnimalEntity animal);
  Future<void> update(AnimalEntity animal);
  Future<void> delete(String id);
}
