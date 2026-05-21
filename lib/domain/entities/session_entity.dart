import 'region_reading_entity.dart';

class SessionEntity {
  const SessionEntity({
    required this.id,
    required this.animalId,
    required this.capturedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.irImagePath,
    this.csvDataPath,
    this.ambientTemp,
    required this.templateUsed,
    this.templateTransform,
    this.notes,
    required this.status,
    this.readings = const [],
  });

  final String id;
  final String animalId;
  final DateTime capturedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String irImagePath;
  final String? csvDataPath;
  final double? ambientTemp;
  final String templateUsed;
  final String? templateTransform;
  final String? notes;
  final String status; // draft, complete
  final List<RegionReadingEntity> readings;
}
