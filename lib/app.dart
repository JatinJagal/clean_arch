import 'package:flutter/material.dart';
import 'package:shoppy_app/core/utils/theme.dart';
import 'package:shoppy_app/src/features/splash/presentation/splash.dart';

class App extends StatelessWidget {
  const App({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: themeData,
      home: const Splash(),
    );
  }
}
