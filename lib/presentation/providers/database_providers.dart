import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/database/app_database.dart';
import '../../data/repositories/animal_repository_impl.dart';
import '../../data/repositories/session_repository_impl.dart';
import '../../domain/repositories/animal_repository.dart';
import '../../domain/repositories/session_repository.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final animalRepositoryProvider = Provider<AnimalRepository>((ref) {
  return AnimalRepositoryImpl(ref.watch(databaseProvider));
});

final sessionRepositoryProvider = Provider<SessionRepository>((ref) {
  return SessionRepositoryImpl(ref.watch(databaseProvider));
});

// --- Animal async providers ---

final allAnimalsProvider = FutureProvider((ref) {
  return ref.watch(animalRepositoryProvider).getAll();
});

// --- Session async providers ---

final allSessionsProvider = FutureProvider((ref) {
  return ref.watch(sessionRepositoryProvider).getAll();
});

final sessionsByAnimalProvider =
    FutureProvider.family<dynamic, String>((ref, animalId) {
  return ref.watch(sessionRepositoryProvider).getByAnimalId(animalId);
});
