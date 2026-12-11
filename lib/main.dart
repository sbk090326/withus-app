import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:withus_app/core/router/app_router.dart';
import 'package:withus_app/core/theme/withus_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: WithusApp()));
}

class WithusApp extends StatelessWidget {
  const WithusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'WithUs',
      debugShowCheckedModeBanner: false,
      theme: WithusTheme.light,
      routerConfig: appRouter,
    );
  }
}
