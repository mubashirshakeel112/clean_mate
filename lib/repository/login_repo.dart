import 'package:clean_mate/services/login_service.dart';

class LoginRepository extends LoginService {
  final LoginService _loginService = LoginServiceImpl();

  @override
  Future<bool> login(String email, String password) async {
    return await _loginService.login(email, password);
  }
}
