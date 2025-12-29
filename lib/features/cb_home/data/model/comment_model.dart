import 'package:vengatchatapp/features/cb_home/data/model/user_model.dart';
import 'package:vengatchatapp/features/cb_home/domain/entity/commententity.dart';

class CommentModel {
  final int id;
  final String body;
  final int postId;
  final int likes;
  final UserModel user;

  CommentModel({
    required this.id,
    required this.body,
    required this.postId,
    required this.likes,
    required this.user,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: json['id'],
      body: json['body'],
      postId: json['postId'],
      likes: json['likes'],
      user: UserModel.fromJson(json['user']),
    );
  }

  CommentEntity toEntity() {
    return CommentEntity(
      id: id,
      body: body,
      postId: postId,
      likes: likes,
      user: user.toEntity(),
    );
  }
}

class CommentPageModel {
  final List<CommentModel> comments;
  final int total;
  final int skip;
  final int limit;

  CommentPageModel({
    required this.comments,
    required this.total,
    required this.skip,
    required this.limit,
  });

  factory CommentPageModel.fromJson(Map<String, dynamic> json) {
    return CommentPageModel(
      comments: (json['comments'] as List)
          .map((e) => CommentModel.fromJson(e))
          .toList(),
      total: json['total'],
      skip: json['skip'],
      limit: json['limit'],
    );
  }

  CommentPageEntity toEntity() {
    return CommentPageEntity(
      comments: comments.map((e) => e.toEntity()).toList(),
      total: total,
      skip: skip,
      limit: limit,
    );
  }
}
