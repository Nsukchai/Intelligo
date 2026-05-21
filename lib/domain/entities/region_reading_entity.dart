class RegionReadingEntity {
  const RegionReadingEntity({
    required this.id,
    required this.sessionId,
    required this.regionName,
    required this.tempLevel,
    this.actualTemp,
    required this.fillColor,
  });

  final String id;
  final String sessionId;
  final String regionName;
  final int tempLevel; // -3 to +3
  final double? actualTemp; // °C from CSV
  final String fillColor; // hex e.g. "#B5D4F4"
}
