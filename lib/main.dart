import 'package:flutter/material.dart';

import 'package:mannai_user_app/routing/route_names.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Optional: keep splash visible for 500ms
  await Future.delayed(const Duration(milliseconds: 1000));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
        theme: ThemeData(
    fontFamily: 'Poppins',
  ),
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
    );
  }
}
