import 'package:dartz/dartz.dart';
import 'package:imp_test/core/failures.dart';
import 'package:imp_test/data/model/post.dart';
import 'package:imp_test/domain/repositories/post_repo.dart';

class PostUsecases {
  final PostRepo postRepo;

  PostUsecases({required this.postRepo});

  Future<Either<Failures, List<PostModel>>> getPosts(int limit, int skip) =>
      postRepo.getPosts(limit, skip);

  Future<Either<Failures, PostModel>> addPost(String title, String body, int userId) =>
      postRepo.addPost(title, body, userId);



  Future<Either<Failures, PostModel>> updatePost(
    int id,
    String title,
    String body,
  ) => postRepo.updatePost(id, title, body);

  Future<Either<Failures, PostModel>> deletePost(int id) =>
      postRepo.deletePost(id);
}
