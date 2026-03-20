import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/loan_repository.dart';

class LoanRepositoryImpl implements LoanRepository {
  @override
  Future<bool> sendOtp(String phone) async {
    await Future.delayed(const Duration(seconds: 1));
    return true; // TODO: wire real API
  }

  @override
  Future<bool> verifyUser(UserEntity user) async {
    await Future.delayed(const Duration(seconds: 1));
    return true; // TODO: wire real API
  }
}
