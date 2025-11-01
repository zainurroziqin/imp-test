import 'dart:convert';

import 'package:imp_test/data/model/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class AuthLocalDatasources {
  Future<void> saveUser(UserModel user);
  Future<UserModel?> getUser();
  Future<void> deleteUser();
}

class AuthLocalDatasourcesImpl implements AuthLocalDatasources{
  final SharedPreferences sp;
  const AuthLocalDatasourcesImpl({required this.sp});
  @override
  Future<void> deleteUser() async {
    await sp.remove('user');
  }

  @override
  Future<UserModel?> getUser() async{
    final userJson = sp.getString('user');
    if(userJson == null) return null;
    return UserModel.fromJson(json.decode(userJson));
  }

  @override
  Future<void> saveUser(UserModel user) async {
    await sp.setString('user', json.encode(user));
  }

}