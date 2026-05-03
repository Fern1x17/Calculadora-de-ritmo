import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/calculators/pace_calculator.dart';
import '../../core/constants/predefined_distances.dart';
import '../../models/lap_result.dart';
import '../../providers/settings_provider.dart';
import '../../widgets/distance_selector.dart';
import '../../widgets/laps_table.dart';
import '../../widgets/partial_lap_toggle.dart';
import '../../widgets/result_card.dart';
import '../../widgets/time_input.dart';

/// Standalone laps screen, kept for potential future use.
/// Laps functionality is also embedded in TimeToPaceScreen and PaceToTimeScreen.
class LapsScreen extends StatefulWidget {
  const LapsScreen({super.key});

  @override
  State<LapsScreen> createState() => _LapsScreenState();
}

class _LapsScreenState extends State<LapsScreen> {
  final _calculator = const PaceCalculator();

  double? _raceDistanceMeters;
  int? _totalTimeSeconds;
  double _lapDistanceMeters = 400.0;
  bool _partialLapFirst = false;

  List<LapResult> _laps = [];

  bool get _hasPartialLap =>
      _raceDistanceMeters != null &&
      _raceDistanceMeters! % _lapDistanceMeters > 0.5;

  void _recalculate() {
    if (_raceDistanceMeters == null || _totalTimeSeconds == null) {
      setState(() => _laps = []);
      return;
    }
    final laps = _calculator.calculateLaps(
      raceDistanceMeters: _raceDistanceMeters!,
      totalTimeSeconds: _totalTimeSeconds!,
      lapDistanceMeters: _lapDistanceMeters,
      partialLapFirst: _partialLapFirst,
    );
    setState(() => _laps = laps);
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final s = settings.strings;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionLabel(s.labelDistance),
          DistanceSelector(
            options: PredefinedDistances.mainScreen(s),
            system: settings.system,
            strings: s,
            onDistanceChanged: (d) {
              _raceDistanceMeters = d;
              _recalculate();
            },
          ),
          const SizedBox(height: 24),
          SectionLabel(s.labelTime),
          TimeInput(
            onTimeChanged: (t) {
              _totalTimeSeconds = t;
              _recalculate();
            },
          ),
          const SizedBox(height: 24),
          SectionLabel(s.labelLapDistance),
          DistanceSelector(
            options: PredefinedDistances.lapsScreen(s),
            system: settings.system,
            strings: s,
            initialIndex: PredefinedDistances.lapDefaultIndex,
            onDistanceChanged: (d) {
              _lapDistanceMeters = d ?? 400.0;
              _recalculate();
            },
          ),
          if (_laps.isNotEmpty && _hasPartialLap) ...[
            const SizedBox(height: 12),
            PartialLapToggle(
              label: s.labelPartialLapFirst,
              value: _partialLapFirst,
              onChanged: (v) {
                setState(() => _partialLapFirst = v);
                _recalculate();
              },
            ),
          ],
          if (_laps.isNotEmpty) ...[
            const SizedBox(height: 28),
            LapsTable(laps: _laps, strings: s),
          ],
        ],
      ),
    );
  }
}
