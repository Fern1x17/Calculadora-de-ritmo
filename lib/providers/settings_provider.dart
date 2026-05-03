import 'package:flutter/foundation.dart';
import '../l10n/app_strings.dart';
import '../models/app_language.dart';
import '../models/measurement_system.dart';
import '../repositories/settings_repository.dart';

class SettingsProvider extends ChangeNotifier {
  final ISettingsRepository _repository;

  MeasurementSystem _system = MeasurementSystem.metric;
  AppLanguage _language = AppLanguage.spanish;
  bool _isDarkMode = false;
  bool _isLoaded = false;

  SettingsProvider(this._repository);

  MeasurementSystem get system => _system;
  AppLanguage get language => _language;
  bool get isDarkMode => _isDarkMode;
  AppStrings get strings => AppStrings.of(_language);
  bool get isLoaded => _isLoaded;

  Future<void> load() async {
    _system = await _repository.loadMeasurementSystem();
    _language = await _repository.loadLanguage();
    _isDarkMode = await _repository.loadDarkMode();
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> setSystem(MeasurementSystem system) async {
    if (_system == system) return;
    _system = system;
    notifyListeners();
    await _repository.saveMeasurementSystem(system);
  }

  Future<void> setLanguage(AppLanguage language) async {
    if (_language == language) return;
    _language = language;
    notifyListeners();
    await _repository.saveLanguage(language);
  }

  Future<void> setDarkMode(bool isDark) async {
    if (_isDarkMode == isDark) return;
    _isDarkMode = isDark;
    notifyListeners();
    await _repository.saveDarkMode(isDark);
  }
}
