import 'package:vengatchatapp/core/helpers/local_dependency_injection.dart';
import 'package:vengatchatapp/features/cb_home/data/data_source/cb_services.dart';
import 'package:vengatchatapp/features/cb_home/data/resository/repository.dart';
import 'package:vengatchatapp/features/cb_home/domain/repository/repository.dart';
import 'package:vengatchatapp/features/cb_home/domain/usecases/cb_usecases.dart';

import 'presentation/statemangement/bloc/cb_bloc.dart';

class CBDependency {
  CBDependency._();

  static void init() {
    // Services
    getIt.registerLazySingleton(() => CbServices());

    // Repository (IMPORTANT FIX)
    getIt.registerLazySingleton<CBRepository>(
      () => CBRepositoryImpl(getIt<CbServices>()),
    );

    // Usecase
    getIt.registerLazySingleton(
      () => GetChatdetailsUsecases(getIt<CBRepository>()),
    );

    // Bloc
    getIt.registerFactory(
      () => CBBloc(getIt<GetChatdetailsUsecases>()),
    );
  }
}
