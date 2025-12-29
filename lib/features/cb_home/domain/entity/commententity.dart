import 'package:vengatchatapp/features/cb_home/domain/entity/userentity.dart';

class CommentEntity {
  final int id;
  final String body;
  final int postId;
  final int likes;
  final UserEntity user;

  const CommentEntity({
    required this.id,
    required this.body,
    required this.postId,
    required this.likes,
    required this.user,
  });
}

class CommentPageEntity {
  final List<CommentEntity> comments;
  final int total;
  final int skip;
  final int limit;

  const CommentPageEntity({
    required this.comments,
    required this.total,
    required this.skip,
    required this.limit,
  });
}
