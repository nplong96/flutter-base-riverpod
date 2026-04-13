import 'dart:convert';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/data/models/user/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sharedPrefsProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError();
});

final appPrefsProvider = Provider<AppPrefs>((ref) {
  return AppPrefs(ref.watch(sharedPrefsProvider));
});

class AppPrefs {
  final SharedPreferences prefs;

  AppPrefs(this.prefs);

  static const _tokenKey = 'token';
  static const _userKey = 'user';

  Future<void> saveToken(String token) async {
    await prefs.setString(_tokenKey, token);
  }

  Future<void> saveUser(String user) async {
    await prefs.setString(_userKey, user);
  }

  UserModel? getUser() {
    final jsonString = prefs.getString(_userKey);
    if (jsonString == null) return null;

    final Map<String, dynamic> jsonMap = jsonDecode(jsonString);
    return UserModel.fromJson(jsonMap);
  }

  String? get token => prefs.getString(_tokenKey);

  Future<void> clear() async {
    await prefs.clear();
  }
}
