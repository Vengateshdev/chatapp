import 'package:vengatchatapp/features/cb_home/domain/entity/userentity.dart';
import 'package:vengatchatapp/features/cb_home/presentation/pages/cb_deails.dart';
import 'package:vengatchatapp/features/cb_home/presentation/widgets/cb_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:vengatchatapp/features/cb_home/domain/entity/commententity.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('CbDetails Page Integration Test', () {
    final comments = [
      CommentEntity(
        id: 1,
        body: 'Hello from Emma!',
        postId: 101,
        likes: 2,
        user: UserEntity(
          id: 1,
          username: 'emma',
          fullName: 'Emma Wilson',
        ),
      ),
      CommentEntity(
        id: 2,
        body: 'Reply from Cameron',
        postId: 101,
        likes: 3,
        user: UserEntity(
          id: 2,
          username: 'cameronp',
          fullName: 'Cameron Perez',
        ),
      ),
    ];

    const lastSeen = 'Active now';
    const userName = 'Emma Wilson';

    testWidgets('CbDetails renders messages and avatars',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: CbDetails(
            comments: comments,
            name: userName,
            lastSeen: lastSeen,
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text(userName), findsOneWidget);

      expect(find.text(lastSeen), findsOneWidget);

      expect(find.text('Hello from Emma!'), findsOneWidget);
      expect(find.text('Reply from Cameron'), findsOneWidget);

      expect(find.byType(CBAvater), findsNWidgets(comments.length));

      await tester.drag(find.byType(SliverList), const Offset(0, -200));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();

      expect(find.text(userName), findsNothing);
    });
  });
}
