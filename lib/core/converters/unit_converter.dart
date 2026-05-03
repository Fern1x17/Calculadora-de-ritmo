import '../../models/measurement_system.dart';

class UnitConverter {
  static const double _metersPerMile = 1609.344;
  static const double _kmPerMile = 1.609344;

  // --- Distance ---
  static double metersToKm(double meters) => meters / 1000.0;
  static double kmToMeters(double km) => km * 1000.0;
  static double metersToMiles(double meters) => meters / _metersPerMile;
  static double milesToMeters(double miles) => miles * _metersPerMile;
  static double kmToMiles(double km) => km / _kmPerMile;

  // --- Pace (seconds per unit) ---
  static double paceKmToMile(double secsPerKm) => secsPerKm * _kmPerMile;
  static double paceMileToKm(double secsPerMile) => secsPerMile / _kmPerMile;

  // --- Speed ---
  static double paceToSpeedKmh(double secsPerKm) =>
      secsPerKm > 0 ? 3600.0 / secsPerKm : 0;
  static double speedKmhToPaceSecsPerKm(double kmh) =>
      kmh > 0 ? 3600.0 / kmh : 0;
  static double kmhToMph(double kmh) => kmh / _kmPerMile;
  static double mphToKmh(double mph) => mph * _kmPerMile;

  /// Returns speed in the user's preferred unit (km/h or mph).
  static double speedForDisplay(double speedKmh, MeasurementSystem system) =>
      system.isMetric ? speedKmh : kmhToMph(speedKmh);

  // --- Formatting ---
  static String formatPace(int totalSeconds) {
    if (totalSeconds <= 0) return '--:--';
    final m = totalSeconds ~/ 60;
    final s = totalSeconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  static String formatTime(int totalSeconds) {
    if (totalSeconds <= 0) return '--:--:--';
    final h = totalSeconds ~/ 3600;
    final m = (totalSeconds % 3600) ~/ 60;
    final s = totalSeconds % 60;
    if (h > 0) {
      return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    }
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  static String formatSpeed(double speed) =>
      speed <= 0 ? '--' : speed.toStringAsFixed(1);

  // --- Custom distance parsing ---
  static double? parseCustomDistance(String input, MeasurementSystem system) {
    final value = double.tryParse(input.replaceAll(',', '.'));
    if (value == null || value <= 0) return null;
    return system.isMetric ? value : milesToMeters(value);
  }
}
