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
import '../../widgets/partial_lap_toggle.dart';
import '../../widgets/pace_input.dart';
import '../../widgets/result_card.dart';

class PaceToTimeScreen extends StatefulWidget {
  const PaceToTimeScreen({super.key});

  @override
  State<PaceToTimeScreen> createState() => _PaceToTimeScreenState();
}

class _PaceToTimeScreenState extends State<PaceToTimeScreen> {
  final _calculator = const PaceCalculator();

  double? _distanceMeters;
  int? _paceSeconds;
  double _lapDistanceMeters = 400.0;
  bool _partialLapFirst = false;

  String _timeString = '--:--:--';
  List<LapResult> _laps = [];

  bool get _hasPartialLap =>
      _distanceMeters != null &&
      _distanceMeters! % _lapDistanceMeters > 0.5;

  void _recalculate(SettingsProvider settings) {
    if (_distanceMeters == null || _paceSeconds == null) {
      setState(() {
        _timeString = '--:--:--';
        _laps = [];
      });
      return;
    }
    final time = _calculator.calculateTime(
      distanceMeters: _distanceMeters!,
      paceSeconds: _paceSeconds!,
      system: settings.system,
    );
    final laps = time > 0
        ? _calculator.calculateLaps(
            raceDistanceMeters: _distanceMeters!,
            totalTimeSeconds: time,
            lapDistanceMeters: _lapDistanceMeters,
            partialLapFirst: _partialLapFirst,
          )
        : <LapResult>[];
    setState(() {
      _timeString = UnitConverter.formatTime(time);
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
          SectionLabel('${s.labelPace} (${settings.system.paceUnit})'),
          PaceInput(
            unit: settings.system.paceUnit,
            onPaceChanged: (p) {
              _paceSeconds = p;
              _recalculate(settings);
            },
          ),
          const SizedBox(height: 28),
          ResultCard(
            label: s.resultTime,
            value: _timeString,
            unit: '',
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
