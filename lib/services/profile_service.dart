import 'package:clean_mate/domain/models/user_model.dart';
import 'package:clean_mate/utilities/current_user_id.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class ProfileService {
  Future<bool> createProfile(UserModel userModel);
  Future<UserModel> getProfile();
  Future<bool> updateProfile(UserModel userModel);
  Future<bool> logout();
}

class ProfileServiceImpl implements ProfileService {
  @override
  Future<bool> createProfile(UserModel userModel) async {
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(CURRENT_USER_ID)
          .set(userModel.toMap());
      return true;
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<UserModel> getProfile() async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('users')
          .doc(CURRENT_USER_ID)
          .get();
      if (snapshot.exists) {
        return UserModel.fromMap(snapshot.data()!);
      } else {
        throw Exception('User not found');
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<bool> updateProfile(UserModel userModel) async {
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(CURRENT_USER_ID)
          .update(userModel.toMap());
      return true;
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<bool> logout() async {
    try {
      await FirebaseAuth.instance.signOut();
      return true;
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
