import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/services/export_service.dart';
import '../../data/services/save_session_service.dart';
import 'database_providers.dart';

final saveSessionServiceProvider = Provider<SaveSessionService>((ref) {
  return SaveSessionService(
    sessionRepo: ref.watch(sessionRepositoryProvider),
    animalRepo: ref.watch(animalRepositoryProvider),
  );
});

final exportServiceProvider = Provider<ExportService>((ref) {
  return const ExportService();
});
