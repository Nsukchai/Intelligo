import 'package:flutter/material.dart';

class ReviewSaveArgs {
  const ReviewSaveArgs({
    required this.animalId,
    required this.regionColors,
    required this.capturedAt,
    this.imagePath,
    this.sessionId,
    this.csvPath,
  });

  final String animalId;
  final String? imagePath;
  final String? csvPath;
  final Map<String, Color> regionColors;
  final DateTime capturedAt;
  final String? sessionId; // null = new session
}
