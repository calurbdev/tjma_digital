import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


class SettingsController with ChangeNotifier {

  static final SettingsController instance = SettingsController._init();
  SettingsController._init();


  ThemeMode _themeMode = ThemeMode.light;
  String _language = 'pt';
  bool _isPrivacyActive = false;

  // Getters públicos
  ThemeMode get themeMode => _themeMode;
  String get language => _language;
  bool get isPrivacyActive => _isPrivacyActive;

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();

    final isDark = prefs.getBool('is_dark_theme') ?? false;
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;

    _language = prefs.getString('language') ?? 'pt';
    _isPrivacyActive = prefs.getBool('is_privacy_active') ?? false;

    notifyListeners();
  }

  Future<void> updateThemeMode(bool isDark) async {
    final newMode = isDark ? ThemeMode.dark : ThemeMode.light;
    if (_themeMode == newMode) return;

    _themeMode = newMode;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_dark_theme', isDark);
  }

  Future<void> updateLanguage(String lang) async {
    if (_language == lang) return;

    _language = lang;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', lang);
  }

  Future<void> updatePrivacy(bool isActive) async {
    if (_isPrivacyActive == isActive) return;

    _isPrivacyActive = isActive;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_privacy_active', isActive);
  }
}