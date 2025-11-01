import 'package:dartz/dartz.dart';
import 'package:imp_test/core/failures.dart';
import 'package:imp_test/data/datasources/local/auth_local_datasources.dart';
import 'package:imp_test/data/datasources/remote/auth_datasources.dart';
import 'package:imp_test/data/model/user.dart';
import 'package:imp_test/domain/model/user_entity.dart';
import 'package:imp_test/domain/repositories/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthDatasources authDatasources;
  final AuthLocalDatasources authLocalDatasources;
  const AuthRepoImpl({
    required this.authDatasources,
    required this.authLocalDatasources,
  });
  @override
  Future<Either<Failures, UserEntity>> login(
    String username,
    String password,
  ) async {
    try {
      final user = await authDatasources.login(username, password);
      return right(user);
    } on ServerFailure catch (e) {
      return left(e);
    } catch (e) {
      return left(GeneralFailure());
    }
  }

  @override
  Future<void> deleteUser() async {
    return authLocalDatasources.deleteUser();
  }

  @override
  Future<UserEntity?> getUser() {
    return authLocalDatasources.getUser();
  }

  @override
  Future<void> saveUser(UserEntity user) {
    if (user is! UserModel) {
      final userModel = UserModel(
        username: user.username,
        accessToken: user.accessToken,
        refreshToken: user.refreshToken,
        id: user.id,
        email: user.email,
        firstName: user.firstName,
        lastName: user.lastName,
        gender: user.gender,
        image: user.image,
      );
      return authLocalDatasources.saveUser(userModel);
    }
    return authLocalDatasources.saveUser(user);
  }

  @override
  void removeAuthorization() {
    return authDatasources.removeAuthorization();
  }

  @override
  void updateAuthorization(String token) {
    return authDatasources.updateAuthorization(token);
  }
}
