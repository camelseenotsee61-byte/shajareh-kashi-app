class FamilyMember {
  final String id;
  final String name;
  final String? birthDate;
  final String? deathDate;
  final String? spouse;
  final String? description;
  final bool isAlive;
  final String? photoPath;
  final String? phoneNumber; // شماره تماس جهت پیامک تبریک تولد
  final String? relation;    // نسبت فامیلی (فرزند، عروس، داماد، نوه و...)
  final String? parentId;    // مشخص‌کننده اتصال به شاخه پدری یا مادری
  final bool isApproved;     // وضعیت تایید توسط مدیر (حمید حسینی)

  FamilyMember({
    this.id = '',
    required this.name,
    this.birthDate,
    this.deathDate,
    this.spouse,
    this.description,
    this.isAlive = true,
    this.photoPath,
    this.phoneNumber,
    this.relation,
    this.parentId,
    this.isApproved = true,
  });
}
