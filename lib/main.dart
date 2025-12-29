import 'package:vengatchatapp/core/helpers/global_blocprovider.dart';
import 'package:vengatchatapp/core/helpers/local_dependency_injection.dart';
import 'package:vengatchatapp/core/theme/light_theme.dart';
import 'package:vengatchatapp/features/cb_home/presentation/pages/cb_deails.dart';
import 'package:vengatchatapp/features/cb_home/presentation/pages/cb_home.dart';
import 'package:vengatchatapp/features/dashboard/presentation/pages/dashboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> main() async {
  await initialDependencyInjection();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: createBlocProviders(),
      child: MaterialApp(
        title: 'Chat App',
        theme: lightTheme,
        home: Dashboard(),
      ),
    );
  }
}
