import 'dart:convert';

import 'package:clean_mate/domain/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class _Key {
  static const String userModel = 'userModel';

  static Map<String, dynamic> defaultValues = {_Key.userModel: ''};
}

class PreferencesService {
  static final PreferencesService _instance = PreferencesService._internal();
  PreferencesService._internal();

  factory PreferencesService() {
    return _instance;
  }

  static late final SharedPreferences _sharedPreferences;
  // static final String _userNameInitialValue = _Key.defaultValues[_Key.userName];

  static Future<void> init() async {
    _sharedPreferences = await SharedPreferences.getInstance();
  }

  static Future<void> setUser(UserModel userModel) async {
    await _sharedPreferences.setString(
      _Key.userModel,
      jsonEncode(userModel.toMap()),
    );
  }

  static UserModel getUser() {
    return UserModel.fromMap(
      jsonDecode(_sharedPreferences.getString(_Key.userModel) ?? '{}'),
    );
  }

  // static Future<void> setUserName(String userName) async {
  //   await _sharedPreferences.setString(_Key.userName, userName);
  // }

  // static String getUserName() {
  //   return _sharedPreferences.getString(_Key.userName) ?? _userNameInitialValue;
  // }

  static Future<void> clear() async {
    await _sharedPreferences.clear();
  }
}
