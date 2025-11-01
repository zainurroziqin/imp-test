import 'package:dartz/dartz.dart';
import 'package:imp_test/core/failures.dart';
import 'package:imp_test/data/model/post.dart';

abstract class PostRepo {
  Future<Either<Failures, List<PostModel>>> getPosts(int limit, int skip);
  Future<Either<Failures, PostModel>> updatePost(
    int id,
    String title,
    String body,
  );
  Future<Either<Failures, PostModel>> addPost(String title, String body, int userId);
  Future<Either<Failures, PostModel>> deletePost(int id);
}
