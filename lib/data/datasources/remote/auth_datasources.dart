import 'package:imp_test/core/failures.dart';
import 'package:imp_test/core/request.dart';
import 'package:imp_test/data/model/user.dart';

abstract class AuthDatasources {
  Future<UserModel> login(String username, String password);
  void updateAuthorization(String token);
  void removeAuthorization();
}

class AuthDatasourcesImpl implements AuthDatasources {
  final Request request;
  const AuthDatasourcesImpl({required this.request});
  @override
  Future<UserModel> login(String username, String password) async {
    final response = await request.post(
      '/auth/login',
      data: {'username': username, 'password': password},
    );
    if (response.statusCode != 200) {
      throw ServerFailure(message: response.data['message']);
    }
    return UserModel.fromJson(response.data);
  }

  @override
  void updateAuthorization(String token) {
    request.updateAuthorization(token);
  }

  @override
  void removeAuthorization() {
    request.removeAuthorization();
  }
}
