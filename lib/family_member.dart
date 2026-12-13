class FamilyMember {
  final String? id;
  final String name;
  final String? birthDate;
  final String? deathDate;
  final String? spouse;
  final String? description;

  const FamilyMember({
    this.id,
    required this.name,
    this.birthDate,
    this.deathDate,
    this.spouse,
    this.description,
  });
}
