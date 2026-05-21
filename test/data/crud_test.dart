import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intelligo/data/database/app_database.dart';
import 'package:intelligo/data/repositories/animal_repository_impl.dart';
import 'package:intelligo/data/repositories/session_repository_impl.dart';
import 'package:intelligo/domain/entities/animal_entity.dart';
import 'package:intelligo/domain/entities/session_entity.dart';

AppDatabase _inMemoryDb() => AppDatabase.forTesting(
      NativeDatabase.memory(
        setup: (db) => db.execute('PRAGMA foreign_keys = ON'),
      ),
    );

void main() {
  late AppDatabase db;
  late AnimalRepositoryImpl animalRepo;
  late SessionRepositoryImpl sessionRepo;

  setUp(() {
    db = _inMemoryDb();
    animalRepo = AnimalRepositoryImpl(db);
    sessionRepo = SessionRepositoryImpl(db);
  });

  tearDown(() => db.close());

  group('AnimalRepository', () {
    final testAnimal = AnimalEntity(
      id: '',
      tagId: 'P-0001',
      name: 'TestPig',
      species: 'pig',
      sex: 'male',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    test('save and getByTagId', () async {
      final id = await animalRepo.save(testAnimal);
      expect(id, isNotEmpty);

      final found = await animalRepo.getByTagId('P-0001');
      expect(found, isNotNull);
      expect(found!.tagId, 'P-0001');
      expect(found.name, 'TestPig');
    });

    test('getAll returns all animals', () async {
      await animalRepo.save(testAnimal);
      await animalRepo.save(testAnimal.copyWith(tagId: 'P-0002'));

      final all = await animalRepo.getAll();
      expect(all.length, 2);
    });

    test('update modifies fields', () async {
      final id = await animalRepo.save(testAnimal);
      final saved = (await animalRepo.getById(id))!;

      await animalRepo.update(saved.copyWith(name: 'UpdatedPig'));
      final updated = await animalRepo.getById(id);
      expect(updated!.name, 'UpdatedPig');
    });

    test('delete removes animal', () async {
      final id = await animalRepo.save(testAnimal);
      await animalRepo.delete(id);
      final result = await animalRepo.getById(id);
      expect(result, isNull);
    });
  });

  group('SessionRepository', () {
    late String animalId;

    setUp(() async {
      animalId = await animalRepo.save(AnimalEntity(
        id: '',
        tagId: 'P-TEST',
        species: 'pig',
        sex: 'female',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ));
    });

    SessionEntity makeSession() => SessionEntity(
          id: '',
          animalId: animalId,
          capturedAt: DateTime.now(),
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
          irImagePath: '/tmp/test.jpg',
          templateUsed: 'pig_side',
          status: 'draft',
        );

    test('save and getById', () async {
      final id = await sessionRepo.save(makeSession());
      expect(id, isNotEmpty);

      final found = await sessionRepo.getById(id);
      expect(found, isNotNull);
      expect(found!.animalId, animalId);
      expect(found.status, 'draft');
    });

    test('getByAnimalId returns sessions for animal', () async {
      await sessionRepo.save(makeSession());
      await sessionRepo.save(makeSession());

      final sessions = await sessionRepo.getByAnimalId(animalId);
      expect(sessions.length, 2);
    });

    test('saveReadings stores region data', () async {
      final sessionId = await sessionRepo.save(makeSession());

      await sessionRepo.saveReadings(
        sessionId,
        {'head': 2, 'shoulder': -1, 'ham': 3},
        {'head': '#EF9F27', 'shoulder': '#85B7EB', 'ham': '#BA7517'},
      );

      final session = await sessionRepo.getById(sessionId);
      expect(session!.readings.length, 3);

      final head = session.readings.firstWhere((r) => r.regionName == 'head');
      expect(head.tempLevel, 2);
      expect(head.fillColor, '#EF9F27');
    });

    test('saveReadings replaces old readings', () async {
      final sessionId = await sessionRepo.save(makeSession());

      await sessionRepo.saveReadings(
          sessionId, {'head': 1}, {'head': '#FAC775'});
      await sessionRepo.saveReadings(
          sessionId, {'shoulder': -2}, {'shoulder': '#378ADD'});

      final session = await sessionRepo.getById(sessionId);
      // old head reading replaced
      expect(session!.readings.length, 1);
      expect(session.readings.first.regionName, 'shoulder');
    });

    test('cascade delete removes sessions with animal', () async {
      await sessionRepo.save(makeSession());
      await animalRepo.delete(animalId);

      final sessions = await sessionRepo.getByAnimalId(animalId);
      expect(sessions, isEmpty);
    });
  });
}
