class UserEntity {
  final int id;
  final String username;
  final String fullName;
  final DateTime? lastSeen; // new field
  final DateTime? lastCommentTime;
  const UserEntity({
    required this.id,
    required this.username,
    required this.fullName,
    this.lastSeen,
    this.lastCommentTime,
  });
}
