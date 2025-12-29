import 'package:vengatchatapp/core/services/failure.dart';
import 'package:vengatchatapp/features/cb_home/data/data_source/cb_services.dart';
import 'package:vengatchatapp/features/cb_home/domain/entity/commententity.dart';
import 'package:vengatchatapp/features/cb_home/domain/repository/repository.dart';
import 'package:fpdart/fpdart.dart';

class CBRepositoryImpl extends CBRepository {
  final CbServices cbServices;
  CBRepositoryImpl(this.cbServices);

  @override
  Future<Either<Failure, CommentPageEntity>> getuserHistory() async {
    try {
      final result = await cbServices.getComments();
      return Right(result.toEntity());
    } catch (e) {
      return const Left(ServerFailure(message: 'Server error'));
    }
  }
}
