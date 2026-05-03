import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/calculators/pace_calculator.dart';
import '../../core/constants/predefined_distances.dart';
import '../../core/converters/unit_converter.dart';
import '../../models/lap_result.dart';
import '../../models/measurement_system.dart';
import '../../providers/settings_provider.dart';
import '../../widgets/distance_selector.dart';
import '../../widgets/laps_table.dart';
import '../../widgets/result_card.dart';
import '../../widgets/partial_lap_toggle.dart';
import '../../widgets/time_input.dart';

class TimeToPaceScreen extends StatefulWidget {
  const TimeToPaceScreen({super.key});

  @override
  State<TimeToPaceScreen> createState() => _TimeToPaceScreenState();
}

class _TimeToPaceScreenState extends State<TimeToPaceScreen> {
  final _calculator = const PaceCalculator();

  double? _distanceMeters;
  int? _timeSeconds;
  double _lapDistanceMeters = 400.0;
  bool _partialLapFirst = false;

  String _paceString = '--:--';
  List<LapResult> _laps = [];

  bool get _hasPartialLap =>
      _distanceMeters != null &&
      _distanceMeters! % _lapDistanceMeters > 0.5;

  void _recalculate(SettingsProvider settings) {
    if (_distanceMeters == null || _timeSeconds == null) {
      setState(() {
        _paceString = '--:--';
        _laps = [];
      });
      return;
    }
    final pace = _calculator.calculatePace(
      distanceMeters: _distanceMeters!,
      timeSeconds: _timeSeconds!,
      system: settings.system,
    );
    final laps = _calculator.calculateLaps(
      raceDistanceMeters: _distanceMeters!,
      totalTimeSeconds: _timeSeconds!,
      lapDistanceMeters: _lapDistanceMeters,
      partialLapFirst: _partialLapFirst,
    );
    setState(() {
      _paceString = UnitConverter.formatPace(pace);
      _laps = laps;
    });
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
              _distanceMeters = d;
              _recalculate(settings);
            },
          ),
          const SizedBox(height: 24),
          SectionLabel(s.labelTime),
          TimeInput(
            onTimeChanged: (t) {
              _timeSeconds = t;
              _recalculate(settings);
            },
          ),
          const SizedBox(height: 28),
          ResultCard(
            label: s.resultPace,
            value: _paceString,
            unit: settings.system.paceUnit,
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
              _recalculate(settings);
            },
          ),
          if (_laps.isNotEmpty && _hasPartialLap) ...[
            const SizedBox(height: 12),
            PartialLapToggle(
              label: s.labelPartialLapFirst,
              value: _partialLapFirst,
              onChanged: (v) {
                setState(() => _partialLapFirst = v);
                _recalculate(settings);
              },
            ),
          ],
          if (_laps.isNotEmpty) ...[
            const SizedBox(height: 16),
            LapsTable(laps: _laps, strings: s),
          ],
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
