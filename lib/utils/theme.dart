import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quick_vault/viewmodels/theme_notifier.dart';

class ThemeDataApp {
  static Color mainColor = const Color.fromARGB(255, 88, 171, 229);
  static Color mainColorDark = const Color.fromARGB(255, 88, 171, 229);

  static Color getMainColor(bool isDarkMode) {
    return isDarkMode ? mainColorDark : mainColor;
  }

  static ThemeData themeData(BuildContext context) {
    final themeNotifier = Provider.of<ThemeNotifier>(context);
    bool isDarkMode = themeNotifier.isDarkMode();
    Brightness themeBrightness =
        isDarkMode ? Brightness.dark : Brightness.light;
    return ThemeData(
      brightness: themeBrightness,
      colorScheme: ColorScheme.fromSeed(
          seedColor: getMainColor(isDarkMode), brightness: themeBrightness),
      useMaterial3: true,
      appBarTheme: AppBarTheme(
        backgroundColor: getMainColor(isDarkMode),
        foregroundColor: Colors.white,
      ),
      textTheme: const TextTheme(
        titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        bodyMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
      ),
    );
  }
}
