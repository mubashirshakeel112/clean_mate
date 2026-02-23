import 'package:clean_mate/domain/models/user_model.dart';
import 'package:clean_mate/services/profile_service.dart';

class ProfileRepository extends ProfileService {
  final ProfileService _profileService = ProfileServiceImpl();

  @override
  Future<bool> createProfile(UserModel userModel) async {
    return await _profileService.createProfile(userModel);
  }

  @override
  Future<UserModel> getProfile() async {
    return await _profileService.getProfile();
  }

  @override
  Future<bool> updateProfile(UserModel userModel) async {
    return await _profileService.updateProfile(userModel);
  }

  @override
  Future<bool> logout() async {
    return await _profileService.logout();
  }
}
