import '../entities/user_entity.dart';

abstract class LoanRepository {
  Future<bool> sendOtp(String phone);
  Future<bool> verifyUser(UserEntity user);
}
