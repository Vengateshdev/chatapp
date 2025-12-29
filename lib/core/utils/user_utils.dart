import 'dart:math';

import 'package:vengatchatapp/features/cb_home/domain/entity/commententity.dart';
import 'package:vengatchatapp/features/cb_home/domain/entity/userentity.dart';

final _random = Random();

final _names = [
  'Vengat Wilson',
  'Cameron Perez',
  'Liam Smith',
  'Olivia Johnson',
  'Noah Brown',
  'Ava Davis',
  'Sophia Lee',
  'Mason Garcia',
  'Kirz Venz',
];

UserEntity generateRandomUser() {
  final name = _names[_random.nextInt(_names.length)];
  final username =
      name.split(' ').first.toLowerCase() + _random.nextInt(1000).toString();
  final id = _random.nextInt(100000); // random id

  return UserEntity(
    id: id,
    username: username,
    fullName: name,
  );
}

CommentEntity generateRandomComment() {
  final user = generateRandomUser();
  final commentBodyOptions = [
    'Hello 👋',
    'How are you?',
    'Nice work!',
    'That’s awesome!',
    'Great thinking!',
    'Happy New Year!',
  ];

  return CommentEntity(
    id: DateTime.now().millisecondsSinceEpoch,
    body: commentBodyOptions[_random.nextInt(commentBodyOptions.length)],
    postId: _random.nextInt(500), // random post id
    likes: _random.nextInt(20),
    user: user,
  );
}
