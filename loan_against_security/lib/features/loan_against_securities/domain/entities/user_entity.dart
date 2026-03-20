class UserEntity {
  final String phone;
  final String? dob;
  final String? pan;
  final bool identifyByDob;

  const UserEntity({
    required this.phone,
    this.dob,
    this.pan,
    required this.identifyByDob,
  });
}
