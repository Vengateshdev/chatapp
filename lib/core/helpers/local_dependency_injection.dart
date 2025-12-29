import 'package:vengatchatapp/features/cb_home/cb_di.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.I;

Future<void> initialDependencyInjection() async {
  CBDependency.init();
}
