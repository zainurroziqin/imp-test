import 'package:equatable/equatable.dart';
import 'package:imp_test/domain/model/post_entity.dart';

class PostModel extends PostEntity with EquatableMixin {
  const PostModel({
    super.id,
    super.title,
    super.body,
    super.userId,
    super.tags,
    super.views,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) => PostModel(
    id: json['id'],
    title: json['title'],
    body: json['body'],
    userId: json['userId'],
    tags: json['tags'] != null ? List<String>.from(json['tags']) : null,
    views: json['views'],
  );
}
