import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.phone,
    super.dob,
    super.pan,
    required super.identifyByDob,
  });

  factory UserModel.fromEntity(UserEntity e) => UserModel(
        phone: e.phone, dob: e.dob, pan: e.pan, identifyByDob: e.identifyByDob);

  Map<String, dynamic> toJson() => {
        'phone': phone, 'dob': dob, 'pan': pan, 'identifyByDob': identifyByDob,
      };
}
