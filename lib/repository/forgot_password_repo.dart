import 'package:clean_mate/services/forgot_password_service.dart';

class ForgotPasswordRepository extends ForgotPasswordService {
  final ForgotPasswordService _forgotPasswordService =
      ForgotPasswordServiceImpl();
  @override
  Future<bool> forgotPassword(String email) async {
    return await _forgotPasswordService.forgotPassword(email);
  }
}
