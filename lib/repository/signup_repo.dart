import 'package:clean_mate/services/signup_service.dart';

class SignupRepository extends SignupService {
  final SignupService _signupService = SignupServiceImpl();
  @override
  Future<bool> signup(String email, String password) async {
    return await _signupService.signup(email, password);
  }
}
