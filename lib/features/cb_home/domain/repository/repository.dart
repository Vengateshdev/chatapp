import 'package:vengatchatapp/core/services/failure.dart';
import 'package:vengatchatapp/features/cb_home/domain/entity/commententity.dart';
import 'package:fpdart/fpdart.dart';

abstract class CBRepository {
  Future<Either<Failure, CommentPageEntity>> getuserHistory();
}
