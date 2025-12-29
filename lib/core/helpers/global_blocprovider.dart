import 'package:vengatchatapp/core/helpers/local_dependency_injection.dart';
import 'package:vengatchatapp/features/cb_home/presentation/statemangement/bloc/cb_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

List<BlocProvider> createBlocProviders() {
  return [BlocProvider<CBBloc>(create: (context) => getIt())];
}
