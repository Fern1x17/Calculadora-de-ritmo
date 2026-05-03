import '../../l10n/app_strings.dart';
import '../../models/distance_option.dart';

class PredefinedDistances {
  static const int lapDefaultIndex = 3; // 400 m

  static List<DistanceOption> mainScreen(AppStrings s) => [
        const DistanceOption(label: '400 m', meters: 400),
        const DistanceOption(label: '800 m', meters: 800),
        const DistanceOption(label: '1000 m', meters: 1000),
        const DistanceOption(label: '1500 m', meters: 1500),
        const DistanceOption(label: '3000 m', meters: 3000),
        const DistanceOption(label: '5 km', meters: 5000),
        const DistanceOption(label: '10 km', meters: 10000),
        DistanceOption(label: s.distanceHalf, meters: 21097.5),
        DistanceOption(label: s.distanceMarathon, meters: 42195),
        DistanceOption(label: s.distanceCustom, meters: 0, isCustom: true),
      ];

  static List<DistanceOption> lapsScreen(AppStrings s) => [
        const DistanceOption(label: '100 m', meters: 100),
        const DistanceOption(label: '200 m', meters: 200),
        const DistanceOption(label: '300 m', meters: 300),
        const DistanceOption(label: '400 m', meters: 400),
        const DistanceOption(label: '500 m', meters: 500),
        const DistanceOption(label: '800 m', meters: 800),
        const DistanceOption(label: '1000 m', meters: 1000),
        const DistanceOption(label: '5000 m', meters: 5000),

        DistanceOption(label: s.distanceCustom, meters: 0, isCustom: true),
      ];
}
