import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeData? _themeData;

  void _setTheme(ThemeData theme) {
    setState(() => _themeData = theme);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ITER CORE',
      theme: _themeData ?? ThemeData.light(),
      routes: {
        '/': (_) => SplashScreen(onThemeLoaded: _setTheme),
        '/login': (_) => Scaffold(
          appBar: AppBar(title: Text('Login Screen')),
          body: Center(
            child: Text(
              '✔️ Login Screen Loaded',
              style: TextStyle(fontSize: 20),
            ),
          ),
        ),
      },
    );
  }
}
