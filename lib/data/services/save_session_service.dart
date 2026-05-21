import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../domain/entities/session_entity.dart';
import '../../domain/repositories/animal_repository.dart';
import '../../domain/repositories/session_repository.dart';
import '../../presentation/screens/review_save/review_save_args.dart';

class SaveSessionService {
  const SaveSessionService({
    required this.sessionRepo,
    required this.animalRepo,
  });

  final SessionRepository sessionRepo;
  final AnimalRepository animalRepo;

  /// Saves (or updates) a session with its region readings.
  /// Returns the session ID that was persisted.
  Future<String> save(
    ReviewSaveArgs args, {
    String? notes,
    double? ambientTemp,
  }) async {
    final animal = await animalRepo.getById(args.animalId);
    if (animal == null) throw Exception('Animal ${args.animalId} not found');

    final sid = args.sessionId ?? const Uuid().v4();

    // Copy IR image into app documents directory with canonical name
    String savedImagePath = args.imagePath ?? '';
    if (args.imagePath != null && args.imagePath!.isNotEmpty) {
      try {
        final docsDir = await getApplicationDocumentsDirectory();
        final base = AppConstants.fileNaming(animal.tagId, args.capturedAt, sid);
        final dest = '${docsDir.path}/$base.jpg';
        if (args.imagePath != dest) {
          await File(args.imagePath!).copy(dest);
        }
        savedImagePath = dest;
      } catch (_) {
        // keep original path on I/O failure
      }
    }

    final entity = SessionEntity(
      id: sid,
      animalId: args.animalId,
      capturedAt: args.capturedAt,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      irImagePath: savedImagePath,
      csvDataPath: args.csvPath,
      templateUsed: 'pig_side',
      status: 'complete',
      notes: notes,
      ambientTemp: ambientTemp,
    );

    if (args.sessionId != null) {
      await sessionRepo.update(entity);
    } else {
      await sessionRepo.save(entity);
    }

    // Write region readings (clears old ones first, handled by repository)
    final levels = <String, int>{};
    final hexColors = <String, String>{};
    for (final entry in args.regionColors.entries) {
      levels[entry.key] = _colorToLevel(entry.value);
      hexColors[entry.key] = _colorToHex(entry.value);
    }
    await sessionRepo.saveReadings(sid, levels, hexColors);

    return sid;
  }

  int _colorToLevel(Color c) {
    for (final entry in AppColors.tempPalette.entries) {
      if (entry.value == c) return entry.key;
    }
    return 0;
  }

  String _colorToHex(Color c) {
    final r = (c.r * 255).round().clamp(0, 255);
    final g = (c.g * 255).round().clamp(0, 255);
    final b = (c.b * 255).round().clamp(0, 255);
    return '#'
        '${r.toRadixString(16).padLeft(2, '0')}'
        '${g.toRadixString(16).padLeft(2, '0')}'
        '${b.toRadixString(16).padLeft(2, '0')}'
        .toUpperCase();
  }
}
