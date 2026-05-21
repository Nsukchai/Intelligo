class AnimalEntity {
  const AnimalEntity({
    required this.id,
    this.name,
    required this.tagId,
    required this.species,
    required this.sex,
    this.birthDate,
    this.breed,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String? name;
  final String tagId;
  final String species;
  final String sex;
  final DateTime? birthDate;
  final String? breed;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  AnimalEntity copyWith({
    String? name,
    String? tagId,
    String? species,
    String? sex,
    DateTime? birthDate,
    String? breed,
    String? notes,
  }) {
    return AnimalEntity(
      id: id,
      name: name ?? this.name,
      tagId: tagId ?? this.tagId,
      species: species ?? this.species,
      sex: sex ?? this.sex,
      birthDate: birthDate ?? this.birthDate,
      breed: breed ?? this.breed,
      notes: notes ?? this.notes,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }
}
