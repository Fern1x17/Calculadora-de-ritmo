import '../../models/measurement_system.dart';
import '../../models/lap_result.dart';
import '../converters/unit_converter.dart';

abstract class IPaceCalculator {
  int calculatePace({
    required double distanceMeters,
    required int timeSeconds,
    required MeasurementSystem system,
  });

  int calculateTime({
    required double distanceMeters,
    required int paceSeconds,
    required MeasurementSystem system,
  });

  List<LapResult> calculateLaps({
    required double raceDistanceMeters,
    required int totalTimeSeconds,
    required double lapDistanceMeters,
    bool partialLapFirst = false,
  });
}

class PaceCalculator implements IPaceCalculator {
  const PaceCalculator();

  @override
  int calculatePace({
    required double distanceMeters,
    required int timeSeconds,
    required MeasurementSystem system,
  }) {
    if (distanceMeters <= 0 || timeSeconds <= 0) return 0;
    final distanceKm = UnitConverter.metersToKm(distanceMeters);
    final secsPerKm = timeSeconds / distanceKm;
    return system.isMetric
        ? secsPerKm.round()
        : UnitConverter.paceKmToMile(secsPerKm).round();
  }

  @override
  int calculateTime({
    required double distanceMeters,
    required int paceSeconds,
    required MeasurementSystem system,
  }) {
    if (distanceMeters <= 0 || paceSeconds <= 0) return 0;
    final distanceKm = UnitConverter.metersToKm(distanceMeters);
    final secsPerKm = system.isMetric
        ? paceSeconds.toDouble()
        : UnitConverter.paceMileToKm(paceSeconds.toDouble());
    return (secsPerKm * distanceKm).round();
  }

  @override
  List<LapResult> calculateLaps({
    required double raceDistanceMeters,
    required int totalTimeSeconds,
    required double lapDistanceMeters,
    bool partialLapFirst = false,
  }) {
    if (raceDistanceMeters <= 0 ||
        totalTimeSeconds <= 0 ||
        lapDistanceMeters <= 0) {
      return [];
    }
    final secsPerMeter = totalTimeSeconds / raceDistanceMeters;
    final fullLaps = (raceDistanceMeters / lapDistanceMeters).floor();
    final remainderMeters = raceDistanceMeters % lapDistanceMeters;
    final hasPartial = remainderMeters > 0.5;

    final results = <LapResult>[];
    double exactCumSecs = 0.0;
    int roundedCumSecs = 0;
    double cumulativeDistance = 0.0;
    int lapNumber = 1;

    void addLap(double distMeters) {
      exactCumSecs += distMeters * secsPerMeter;
      final newRounded = exactCumSecs.round();
      cumulativeDistance += distMeters;
      results.add(LapResult(
        lapNumber: lapNumber++,
        lapDistanceMeters: distMeters,
        lapTimeSeconds: newRounded - roundedCumSecs,
        cumulativeTimeSeconds: newRounded,
        cumulativeDistanceMeters: cumulativeDistance,
      ));
      roundedCumSecs = newRounded;
    }

    if (hasPartial && partialLapFirst) addLap(remainderMeters);
    for (int i = 0; i < fullLaps; i++) addLap(lapDistanceMeters);
    if (hasPartial && !partialLapFirst) addLap(remainderMeters);

    return results;
  }
}
