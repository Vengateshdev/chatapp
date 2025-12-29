import 'package:vengatchatapp/core/services/failure.dart';
import 'package:vengatchatapp/features/cb_home/domain/entity/commententity.dart';
import 'package:vengatchatapp/features/cb_home/domain/repository/repository.dart';
import 'package:fpdart/fpdart.dart';

class GetChatdetailsUsecases {
  final CBRepository repo;

  GetChatdetailsUsecases(this.repo);

  Future<Either<Failure, CommentPageEntity>> call() {
    return repo.getuserHistory();
  }
}
