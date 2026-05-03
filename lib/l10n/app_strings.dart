import '../models/app_language.dart';

abstract class AppStrings {
  const AppStrings();

  // Bottom navigation
  String get navTimeToPace;
  String get navPaceToTime;
  String get navSpeedToPace;
  String get navPaceToSpeed;

  // Screen titles
  String get titleTimeToPace;
  String get titlePaceToTime;
  String get titleSpeedToPace;
  String get titlePaceToSpeed;
  String get titleSettings;

  // Section labels
  String get labelDistance;
  String get labelTime;
  String get labelPace;
  String get labelSpeed;
  String get labelLapDistance;
  String get labelLaps;

  // Result card labels
  String get resultPace;
  String get resultTime;
  String get resultSpeed;

  // Settings
  String get settingsMeasurementSystem;
  String get settingsMetric;
  String get settingsMetricSubtitle;
  String get settingsImperial;
  String get settingsImperialSubtitle;
  String get settingsLanguage;
  String get settingsSpanish;
  String get settingsEnglish;
  String get settingsInfoText;
  String get settingsAppearance;
  String get settingsDarkMode;
  String get settingsDarkModeSubtitle;

  // Laps options
  String get labelPartialLapFirst;

  // Laps table headers
  String get lapTableLap;
  String get lapTableDistance;
  String get lapTableLapTime;
  String get lapTableTotalTime;

  // Distance labels (translatable)
  String get distanceHalf;
  String get distanceMarathon;
  String get distanceCustom;

  // Speed units
  String get unitKmh;
  String get unitMph;

  // Custom distance field label
  String get customDistanceLabelMetric;
  String get customDistanceLabelImperial;

  // Helpers
  String customDistanceLabel(bool isMetric) =>
      isMetric ? customDistanceLabelMetric : customDistanceLabelImperial;

  String speedUnit(bool isMetric) => isMetric ? unitKmh : unitMph;

  factory AppStrings.of(AppLanguage language) => switch (language) {
        AppLanguage.spanish => const SpanishStrings(),
        AppLanguage.english => const EnglishStrings(),
      };
}

class SpanishStrings extends AppStrings {
  const SpanishStrings();

  @override
  String get navTimeToPace => 'T → Ritmo';
  @override
  String get navPaceToTime => 'R → Tiempo';
  @override
  String get navSpeedToPace => 'V → Ritmo';
  @override
  String get navPaceToSpeed => 'R → Veloc.';

  @override
  String get titleTimeToPace => 'Tiempo → Ritmo';
  @override
  String get titlePaceToTime => 'Ritmo → Tiempo';
  @override
  String get titleSpeedToPace => 'Velocidad → Ritmo';
  @override
  String get titlePaceToSpeed => 'Ritmo → Velocidad';
  @override
  String get titleSettings => 'Ajustes';

  @override
  String get labelDistance => 'Distancia';
  @override
  String get labelTime => 'Tiempo';
  @override
  String get labelPace => 'Ritmo';
  @override
  String get labelSpeed => 'Velocidad';
  @override
  String get labelLapDistance => 'Distancia de vuelta';
  @override
  String get labelLaps => 'Vueltas';

  @override
  String get resultPace => 'Ritmo';
  @override
  String get resultTime => 'Tiempo';
  @override
  String get resultSpeed => 'Velocidad';

  @override
  String get settingsMeasurementSystem => 'Sistema de medición';
  @override
  String get settingsMetric => 'Métrico';
  @override
  String get settingsMetricSubtitle => 'km, min/km';
  @override
  String get settingsImperial => 'Imperial';
  @override
  String get settingsImperialSubtitle => 'mi, min/mi';
  @override
  String get settingsLanguage => 'Idioma';
  @override
  String get settingsSpanish => 'Español';
  @override
  String get settingsEnglish => 'Inglés';
  @override
  String get settingsInfoText =>
      'Las distancias predefinidas son las mismas en ambos sistemas ya que corresponden a distancias estándar del atletismo.';
  @override
  String get settingsAppearance => 'Apariencia';
  @override
  String get settingsDarkMode => 'Modo oscuro';
  @override
  String get settingsDarkModeSubtitle => 'Apariencia oscura';

  @override
  String get labelPartialLapFirst => 'Parcial al inicio';

  @override
  String get lapTableLap => 'Vuelta';
  @override
  String get lapTableDistance => 'Distancia';
  @override
  String get lapTableLapTime => 'T. vuelta';
  @override
  String get lapTableTotalTime => 'T. total';

  @override
  String get distanceHalf => 'Media';
  @override
  String get distanceMarathon => 'Maratón';
  @override
  String get distanceCustom => 'Personalizada';

  @override
  String get unitKmh => 'km/h';
  @override
  String get unitMph => 'mph';
  @override
  String get customDistanceLabelMetric => 'Distancia (m)';
  @override
  String get customDistanceLabelImperial => 'Distancia (mi)';
}

class EnglishStrings extends AppStrings {
  const EnglishStrings();

  @override
  String get navTimeToPace => 'T → Pace';
  @override
  String get navPaceToTime => 'P → Time';
  @override
  String get navSpeedToPace => 'Sp → Pace';
  @override
  String get navPaceToSpeed => 'P → Speed';

  @override
  String get titleTimeToPace => 'Time → Pace';
  @override
  String get titlePaceToTime => 'Pace → Time';
  @override
  String get titleSpeedToPace => 'Speed → Pace';
  @override
  String get titlePaceToSpeed => 'Pace → Speed';
  @override
  String get titleSettings => 'Settings';

  @override
  String get labelDistance => 'Distance';
  @override
  String get labelTime => 'Time';
  @override
  String get labelPace => 'Pace';
  @override
  String get labelSpeed => 'Speed';
  @override
  String get labelLapDistance => 'Lap distance';
  @override
  String get labelLaps => 'Laps';

  @override
  String get resultPace => 'Pace';
  @override
  String get resultTime => 'Time';
  @override
  String get resultSpeed => 'Speed';

  @override
  String get settingsMeasurementSystem => 'Measurement system';
  @override
  String get settingsMetric => 'Metric';
  @override
  String get settingsMetricSubtitle => 'km, min/km';
  @override
  String get settingsImperial => 'Imperial';
  @override
  String get settingsImperialSubtitle => 'mi, min/mi';
  @override
  String get settingsLanguage => 'Language';
  @override
  String get settingsSpanish => 'Spanish';
  @override
  String get settingsEnglish => 'English';
  @override
  String get settingsInfoText =>
      'Predefined distances are the same in both systems as they correspond to standard athletics distances.';
  @override
  String get settingsAppearance => 'Appearance';
  @override
  String get settingsDarkMode => 'Dark mode';
  @override
  String get settingsDarkModeSubtitle => 'Dark appearance';

  @override
  String get labelPartialLapFirst => 'Partial lap first';

  @override
  String get lapTableLap => 'Lap';
  @override
  String get lapTableDistance => 'Distance';
  @override
  String get lapTableLapTime => 'Lap time';
  @override
  String get lapTableTotalTime => 'Total time';

  @override
  String get distanceHalf => 'Half';
  @override
  String get distanceMarathon => 'Marathon';
  @override
  String get distanceCustom => 'Custom';

  @override
  String get unitKmh => 'km/h';
  @override
  String get unitMph => 'mph';
  @override
  String get customDistanceLabelMetric => 'Distance (m)';
  @override
  String get customDistanceLabelImperial => 'Distance (mi)';
}
