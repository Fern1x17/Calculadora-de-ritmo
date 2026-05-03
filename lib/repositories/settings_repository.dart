import 'package:shared_preferences/shared_preferences.dart';
import '../models/app_language.dart';
import '../models/measurement_system.dart';

abstract class ISettingsRepository {
  Future<MeasurementSystem> loadMeasurementSystem();
  Future<void> saveMeasurementSystem(MeasurementSystem system);
  Future<AppLanguage> loadLanguage();
  Future<void> saveLanguage(AppLanguage language);
  Future<bool> loadDarkMode();
  Future<void> saveDarkMode(bool isDark);
}

class SettingsRepository implements ISettingsRepository {
  static const String _systemKey = 'measurement_system';
  static const String _languageKey = 'app_language';
  static const String _darkModeKey = 'dark_mode';

  @override
  Future<MeasurementSystem> loadMeasurementSystem() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString(_systemKey);
    return value == 'imperial'
        ? MeasurementSystem.imperial
        : MeasurementSystem.metric;
  }

  @override
  Future<void> saveMeasurementSystem(MeasurementSystem system) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _systemKey,
      system == MeasurementSystem.imperial ? 'imperial' : 'metric',
    );
  }

  @override
  Future<AppLanguage> loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString(_languageKey);
    return value == 'english' ? AppLanguage.english : AppLanguage.spanish;
  }

  @override
  Future<void> saveLanguage(AppLanguage language) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _languageKey,
      language == AppLanguage.english ? 'english' : 'spanish',
    );
  }

  @override
  Future<bool> loadDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_darkModeKey) ?? false;
  }

  @override
  Future<void> saveDarkMode(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkModeKey, isDark);
  }
}
