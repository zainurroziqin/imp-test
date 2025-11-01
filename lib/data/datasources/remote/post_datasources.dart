import 'package:imp_test/core/failures.dart';
import 'package:imp_test/core/request.dart';
import 'package:imp_test/data/model/post.dart';

abstract class PostDatasources {
  Future<List<PostModel>> getPosts(int limit, int skip);
  Future<PostModel> addPost(String title, String body, int userId);
  Future<PostModel> updatePost(int id, String title, String body);
  Future<PostModel> deletePost(int id);
}

class PostDatasourcesImpl implements PostDatasources {
  final Request request;

  const PostDatasourcesImpl({required this.request});

  @override
  Future<PostModel> addPost(String title, String body, int userId) async {
    final response = await request.post(
      '/posts/add',
      data: {'title': title, 'body': body, 'userId': userId},
    );
    if (response.statusCode != 201) {
      throw ServerFailure(message: 'Failed to add post');
    }
    return PostModel.fromJson(response.data);
  }

  @override
  Future<PostModel> deletePost(int id) async {
    final response = await request.delete('/posts/$id');
    if (response.statusCode != 200) {
      throw ServerFailure(message: 'Failed to delete post');
    }
    return PostModel.fromJson(response.data);
  }

  @override
  Future<List<PostModel>> getPosts(int limit, int skip,) async {
    final response = await request.get(
      '/posts',
      queryParameters: {
        'limit': limit,
        'skip': skip,
        'sortBy': 'id',
        'order': 'desc',

      },
    );
    if (response.statusCode != 200) {
      throw ServerFailure(message: 'Failed to get posts');
    }
    return (response.data['posts'] as List)
        .map((e) => PostModel.fromJson(e))
        .toList();
  }

  @override
  Future<PostModel> updatePost(int id, String title, String body) async {
    final response = await request.put(
      '/posts/$id',
      data: {'title': title, 'body': body},
    );
    if (response.statusCode != 200) {
      throw ServerFailure(message: 'Failed to update post');
    }
    return PostModel.fromJson(response.data);
  }
}
