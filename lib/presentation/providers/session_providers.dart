import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/animal_entity.dart';
import '../../domain/entities/session_entity.dart';
import 'database_providers.dart';

class SessionWithAnimal {
  const SessionWithAnimal({required this.session, this.animal});
  final SessionEntity session;
  final AnimalEntity? animal;
}

final recentSessionsProvider =
    FutureProvider<List<SessionWithAnimal>>((ref) async {
  final sessions = await ref.watch(sessionRepositoryProvider).getAll();
  final animalRepo = ref.read(animalRepositoryProvider);
  return Future.wait(
    sessions.map((s) async {
      final animal = await animalRepo.getById(s.animalId);
      return SessionWithAnimal(session: s, animal: animal);
    }),
  );
});

final animalsBySpeciesProvider =
    FutureProvider.family<List<AnimalEntity>, String>((ref, species) async {
  final all = await ref.watch(animalRepositoryProvider).getAll();
  return all.where((a) => a.species == species).toList();
});
