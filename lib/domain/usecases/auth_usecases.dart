import 'package:dartz/dartz.dart';
import 'package:imp_test/core/failures.dart';
import 'package:imp_test/domain/model/user_entity.dart';
import 'package:imp_test/domain/repositories/auth_repo.dart';

class AuthUsecases {
  final AuthRepo authRepo;
  const AuthUsecases({required this.authRepo});
  Future<Either<Failures, UserEntity>> login(
    String username,
    String password,
  ) => authRepo.login(username, password);

  Future<void> saveUser(UserEntity user) => authRepo.saveUser(user);
  Future<void> deleteUser() => authRepo.deleteUser();
  Future<UserEntity?> getUser() => authRepo.getUser();
  void updateAuthorization(String token) => authRepo.updateAuthorization(token);
  void removeAuthorization() => authRepo.removeAuthorization();
}
