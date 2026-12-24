class FamilyMember {
  final String id;
  final String name;
  final String? parentId;
  final String? parentName;
  final String? birthDate;
  final String? deathDate;
  final String? spouse;
  final String? description;

  const FamilyMember({
    required this.id,
    required this.name,
    this.parentId,
    this.parentName,
    this.birthDate,
    this.deathDate,
    this.spouse,
    this.description,
  });
}
