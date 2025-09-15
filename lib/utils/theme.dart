import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

class AppTheme {
  static final light = ThemeData(
    colorSchemeSeed: Colors.teal,
    useMaterial3: true,
    brightness: Brightness.light,
  );

  static final dark = ThemeData(
    colorSchemeSeed: Colors.teal,
    useMaterial3: true,
    brightness: Brightness.dark,
  );
}

class ThemeHelper {
  static void toggleDark(bool isDark) {
    final storage = GetStorage();
    storage.write('dark', isDark);
  }
}
