enum MeasurementSystem { metric, imperial }

extension MeasurementSystemExtension on MeasurementSystem {
  bool get isMetric => this == MeasurementSystem.metric;
  String get paceUnit => isMetric ? 'min/km' : 'min/mi';
  String get distanceUnit => isMetric ? 'm' : 'mi';
}
