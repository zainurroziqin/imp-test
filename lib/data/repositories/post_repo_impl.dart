import 'package:dartz/dartz.dart';
import 'package:imp_test/core/failures.dart';
import 'package:imp_test/data/datasources/remote/post_datasources.dart';
import 'package:imp_test/data/model/post.dart';
import 'package:imp_test/domain/repositories/post_repo.dart';

class PostRepoImpl implements PostRepo {
  final PostDatasources postDatasources;

  const PostRepoImpl({required this.postDatasources});

  @override
  Future<Either<Failures, PostModel>> addPost(String title, String body, int userId) async {
    try {
      final post = await postDatasources.addPost(title, body, userId);
      return right(post);
    } on ServerFailure catch (e) {
      return left(e);
    } catch (e) {
      return left(GeneralFailure());
    }
  }

  @override
  Future<Either<Failures, PostModel>> deletePost(int id) async {
    try {
      final post = await postDatasources.deletePost(id);
      return right(post);
    } on ServerFailure catch (e) {
      return left(e);
    } catch (e) {
      return left(GeneralFailure());
    }
  }

  @override
  Future<Either<Failures, List<PostModel>>> getPosts(
    int limit,
    int skip,
  ) async {
    try {
    final posts = await postDatasources.getPosts(limit, skip);
    return right(posts);
    } on ServerFailure catch (e) {
      return left(e);
    } catch (e) {
      return left(GeneralFailure());
    }
  }

  @override
  Future<Either<Failures, PostModel>> updatePost(
    int id,
    String title,
    String body,
  ) async {
    try {
      final post = await postDatasources.updatePost(id, title, body);
      return right(post);
    } on ServerFailure catch (e) {
      return left(e);
    } catch (e) {
      return left(GeneralFailure());
    }
  }
}
