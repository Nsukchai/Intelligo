import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/region_reading_entity.dart';
import '../../domain/entities/session_entity.dart';
import '../../domain/repositories/session_repository.dart';
import '../database/app_database.dart';

class SessionRepositoryImpl implements SessionRepository {
  SessionRepositoryImpl(this._db);

  final AppDatabase _db;
  final _uuid = const Uuid();

  @override
  Future<List<SessionEntity>> getAll() async {
    final rows = await (_db.select(_db.sessions)
          ..orderBy([(t) => OrderingTerm.desc(t.capturedAt)]))
        .get();
    return Future.wait(rows.map(_toEntity));
  }

  @override
  Future<List<SessionEntity>> getByAnimalId(String animalId) async {
    final rows = await (_db.select(_db.sessions)
          ..where((t) => t.animalId.equals(animalId))
          ..orderBy([(t) => OrderingTerm.desc(t.capturedAt)]))
        .get();
    return Future.wait(rows.map(_toEntity));
  }

  @override
  Future<SessionEntity?> getById(String id) async {
    final row = await (_db.select(_db.sessions)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : _toEntity(row);
  }

  @override
  Future<String> save(SessionEntity session) async {
    final id = session.id.isNotEmpty ? session.id : _uuid.v4();
    await _db.into(_db.sessions).insert(
          SessionsCompanion.insert(
            id: id,
            animalId: session.animalId,
            capturedAt: session.capturedAt,
            irImagePath: session.irImagePath,
            csvDataPath: Value(session.csvDataPath),
            ambientTemp: Value(session.ambientTemp),
            templateUsed:
                Value(session.templateUsed),
            templateTransform: Value(session.templateTransform),
            notes: Value(session.notes),
            status: Value(session.status),
          ),
        );
    return id;
  }

  @override
  Future<void> update(SessionEntity session) async {
    await (_db.update(_db.sessions)..where((t) => t.id.equals(session.id)))
        .write(
      SessionsCompanion(
        capturedAt: Value(session.capturedAt),
        irImagePath: Value(session.irImagePath),
        csvDataPath: Value(session.csvDataPath),
        ambientTemp: Value(session.ambientTemp),
        templateTransform: Value(session.templateTransform),
        notes: Value(session.notes),
        status: Value(session.status),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  @override
  Future<void> delete(String id) async {
    await (_db.delete(_db.sessions)..where((t) => t.id.equals(id))).go();
  }

  @override
  Future<void> saveReadings(
    String sessionId,
    Map<String, int> regionLevels,
    Map<String, String> regionColors,
  ) async {
    await (_db.delete(_db.regionReadings)
          ..where((t) => t.sessionId.equals(sessionId)))
        .go();

    for (final entry in regionLevels.entries) {
      await _db.into(_db.regionReadings).insert(
            RegionReadingsCompanion.insert(
              id: _uuid.v4(),
              sessionId: sessionId,
              regionName: entry.key,
              tempLevel: entry.value,
              fillColor: regionColors[entry.key] ?? '#B5D4F4',
            ),
          );
    }
  }

  Future<SessionEntity> _toEntity(Session row) async {
    final readings = await (_db.select(_db.regionReadings)
          ..where((t) => t.sessionId.equals(row.id)))
        .get();

    return SessionEntity(
      id: row.id,
      animalId: row.animalId,
      capturedAt: row.capturedAt,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
      irImagePath: row.irImagePath,
      csvDataPath: row.csvDataPath,
      ambientTemp: row.ambientTemp,
      templateUsed: row.templateUsed,
      templateTransform: row.templateTransform,
      notes: row.notes,
      status: row.status,
      readings: readings
          .map((r) => RegionReadingEntity(
                id: r.id,
                sessionId: r.sessionId,
                regionName: r.regionName,
                tempLevel: r.tempLevel,
                actualTemp: r.actualTemp,
                fillColor: r.fillColor,
              ))
          .toList(),
    );
  }
}
