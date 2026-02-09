import 'package:flutter/material.dart';
import 'onboarding/onboarding_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}
class _MyAppState extends State<MyApp> {
  ThemeMode themeMode = ThemeMode.light;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: themeMode,

      home: OnboardingScreen(
        onThemeChanged: (isDark) {
          setState(() {
            themeMode =
            isDark ? ThemeMode.dark : ThemeMode.light;
          });
        },
      ),
    );
  }
}

