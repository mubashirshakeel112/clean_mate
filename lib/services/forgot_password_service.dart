import 'package:firebase_auth/firebase_auth.dart';

abstract class ForgotPasswordService {
  Future<bool> forgotPassword(String email);
}

class ForgotPasswordServiceImpl implements ForgotPasswordService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  @override
  Future<bool> forgotPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      return true;
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
