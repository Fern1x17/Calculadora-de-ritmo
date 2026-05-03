import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../core/converters/unit_converter.dart';
import '../../core/theme/app_theme.dart';
import '../../models/measurement_system.dart';
import '../../providers/settings_provider.dart';
import '../../widgets/result_card.dart';

class SpeedToPaceScreen extends StatefulWidget {
  const SpeedToPaceScreen({super.key});

  @override
  State<SpeedToPaceScreen> createState() => _SpeedToPaceScreenState();
}

class _SpeedToPaceScreenState extends State<SpeedToPaceScreen> {
  final _controller = TextEditingController();
  String _paceString = '--:--';

  @override
  void initState() {
    super.initState();
    _controller.addListener(_recalculate);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _recalculate() {
    final settings = context.read<SettingsProvider>();
    final input = double.tryParse(_controller.text.replaceAll(',', '.'));
    if (input == null || input <= 0) {
      setState(() => _paceString = '--:--');
      return;
    }
    final speedKmh =
        settings.system.isMetric ? input : UnitConverter.mphToKmh(input);
    final secsPerKm = UnitConverter.speedKmhToPaceSecsPerKm(speedKmh);
    final paceSeconds = settings.system.isMetric
        ? secsPerKm.round()
        : UnitConverter.paceKmToMile(secsPerKm).round();
    setState(() => _paceString = UnitConverter.formatPace(paceSeconds));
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
          SectionLabel(s.labelSpeed),
          _SpeedInput(
            controller: _controller,
            unit: s.speedUnit(settings.system.isMetric),
          ),
          const SizedBox(height: 28),
          ResultCard(
            label: s.resultPace,
            value: _paceString,
            unit: settings.system.paceUnit,
          ),
        ],
      ),
    );
  }
}

class _SpeedInput extends StatelessWidget {
  final TextEditingController controller;
  final String unit;

  const _SpeedInput({required this.controller, required this.unit});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[\d,.]')),
      ],
      decoration: InputDecoration(
        hintText: '0.0',
        hintStyle: TextStyle(color: context.colorTextSecondary),
        suffixText: unit,
        suffixStyle: TextStyle(
          color: context.colorTextSecondary,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
