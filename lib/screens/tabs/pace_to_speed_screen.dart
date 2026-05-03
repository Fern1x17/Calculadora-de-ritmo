import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/converters/unit_converter.dart';
import '../../models/measurement_system.dart';
import '../../providers/settings_provider.dart';
import '../../widgets/pace_input.dart';
import '../../widgets/result_card.dart';

class PaceToSpeedScreen extends StatefulWidget {
  const PaceToSpeedScreen({super.key});

  @override
  State<PaceToSpeedScreen> createState() => _PaceToSpeedScreenState();
}

class _PaceToSpeedScreenState extends State<PaceToSpeedScreen> {
  int? _paceSeconds;
  String _speedString = '--';

  void _recalculate(SettingsProvider settings) {
    if (_paceSeconds == null || _paceSeconds! <= 0) {
      setState(() => _speedString = '--');
      return;
    }
    final secsPerKm = settings.system.isMetric
        ? _paceSeconds!.toDouble()
        : UnitConverter.paceMileToKm(_paceSeconds!.toDouble());
    final speedKmh = UnitConverter.paceToSpeedKmh(secsPerKm);
    final display = UnitConverter.speedForDisplay(speedKmh, settings.system);
    setState(() => _speedString = UnitConverter.formatSpeed(display));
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
            label: s.resultSpeed,
            value: _speedString,
            unit: s.speedUnit(settings.system.isMetric),
          ),
        ],
      ),
    );
  }
}
