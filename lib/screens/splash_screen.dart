import 'package:flutter/material.dart';
import '../services/theme_service.dart';
import '../themes/app_theme.dart';
import '../models/theme_model.dart';

class SplashScreen extends StatefulWidget {
  final Function(ThemeData) onThemeLoaded;

  const SplashScreen({super.key, required this.onThemeLoaded});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  ThemeModel? _themeModel;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final themeModel = await ThemeService.loadTheme();
    widget.onThemeLoaded(AppTheme.fromModel(themeModel));

    setState(() {
      _themeModel = themeModel;
    });

    await Future.delayed(Duration(seconds: 2));
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _themeModel == null
            ? CircularProgressIndicator()
            : Image.asset(_themeModel!.logoUrl, height: 120),
      ),
    );
  }
}
