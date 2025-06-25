import '../models/theme_model.dart';

class ThemeService {
  static Future<ThemeModel> loadTheme() async {
    // Replace with Firestore fetch later
    final mockData = {
      'primaryColor': '0xFF2971F5',
      'fontFamily': 'Roboto',
      'logoUrl': 'assets/logos/itercore_logo.png',
    };
    return ThemeModel.fromMap(mockData);
  }
}
