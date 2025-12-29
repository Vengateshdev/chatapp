import 'package:vengatchatapp/features/cb_home/domain/entity/userentity.dart';
import 'package:vengatchatapp/features/cb_home/domain/usecases/cb_usecases.dart';
import 'package:vengatchatapp/features/cb_home/presentation/pages/cb_home.dart';
import 'package:vengatchatapp/features/cb_home/presentation/statemangement/bloc/cb_bloc.dart';
import 'package:vengatchatapp/features/cb_home/domain/entity/commententity.dart';
import 'package:vengatchatapp/features/cb_home/presentation/widgets/cb_user_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

import 'mock.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  late CBBloc cbBloc;
  late GetChatdetailsUsecases usecase;
  late MockCBRepository mockRepo;

  setUp(() {
    mockRepo = MockCBRepository();
    usecase = GetChatdetailsUsecases(mockRepo);
    cbBloc = CBBloc(usecase);
  });

  testWidgets('CBHome loads initial comments and adds new comment',
      (WidgetTester tester) async {
    when(() => mockRepo.getuserHistory()).thenAnswer(
      (_) async => Right(
        CommentPageEntity(
          comments: [
            CommentEntity(
              id: 1,
              body: 'Initial Comment',
              postId: 1,
              likes: 0,
              user: UserEntity(
                id: 1,
                username: 'emma',
                fullName: 'Emma Wilson',
              ),
            ),
          ],
          total: 1,
          skip: 0,
          limit: 1,
        ),
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<CBBloc>.value(
          value: cbBloc,
          child: const CBHome(),
        ),
      ),
    );

    cbBloc.add(GetUserData());
    await tester.pumpAndSettle();

    expect(find.text('Initial Comment'), findsOneWidget);
    expect(find.byType(CBUserCard), findsWidgets);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    expect(find.textContaining('Added Successfully'), findsOneWidget);

    expect(find.byType(CBUserCard), findsWidgets);
  });
}
