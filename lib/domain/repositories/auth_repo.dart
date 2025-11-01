import 'package:dartz/dartz.dart';
import 'package:imp_test/core/failures.dart';
import 'package:imp_test/domain/model/user_entity.dart';

abstract class AuthRepo {
  Future<Either<Failures, UserEntity>> login(String username, String password);
  Future<void> saveUser(UserEntity user);
  Future<UserEntity?> getUser();
  Future<void> deleteUser();
  void updateAuthorization(String token);
  void removeAuthorization();
}
