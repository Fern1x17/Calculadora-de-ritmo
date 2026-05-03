class LapResult {
  final int lapNumber;
  final double lapDistanceMeters;
  final int lapTimeSeconds;
  final int cumulativeTimeSeconds;
  final double cumulativeDistanceMeters;

  const LapResult({
    required this.lapNumber,
    required this.lapDistanceMeters,
    required this.lapTimeSeconds,
    required this.cumulativeTimeSeconds,
    required this.cumulativeDistanceMeters,
  });
}
