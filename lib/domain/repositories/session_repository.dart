import '../entities/session_entity.dart';

abstract interface class SessionRepository {
  Future<List<SessionEntity>> getAll();
  Future<List<SessionEntity>> getByAnimalId(String animalId);
  Future<SessionEntity?> getById(String id);
  Future<String> save(SessionEntity session);
  Future<void> update(SessionEntity session);
  Future<void> delete(String id);
  Future<void> saveReadings(
      String sessionId, Map<String, int> regionLevels, Map<String, String> regionColors);
}
