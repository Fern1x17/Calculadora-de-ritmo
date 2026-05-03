import 'package:flutter/material.dart';
import '../core/converters/unit_converter.dart';
import '../core/theme/app_theme.dart';
import '../l10n/app_strings.dart';
import '../models/lap_result.dart';

class LapsTable extends StatelessWidget {
  final List<LapResult> laps;
  final AppStrings strings;

  const LapsTable({super.key, required this.laps, required this.strings});

  @override
  Widget build(BuildContext context) {
    if (laps.isEmpty) return const SizedBox.shrink();
    return Container(
      decoration: BoxDecoration(
        color: context.colorSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.colorDivider),
      ),
      child: Column(
        children: [
          _TableHeader(strings: strings),
          ...laps.asMap().entries.map((e) {
            final isLast = e.key == laps.length - 1;
            return _LapRow(lap: e.value, isLast: isLast);
          }),
        ],
      ),
    );
  }
}

class _TableHeader extends StatelessWidget {
  final AppStrings strings;
  const _TableHeader({required this.strings});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: context.colorChipUnselected,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Row(
        children: [
          Expanded(flex: 1, child: _HeaderCell(strings.lapTableLap)),
          Expanded(flex: 2, child: _HeaderCell(strings.lapTableDistance)),
          Expanded(flex: 2, child: _HeaderCell(strings.lapTableLapTime)),
          Expanded(flex: 2, child: _HeaderCell(strings.lapTableTotalTime)),
        ],
      ),
    );
  }
}

class _HeaderCell extends StatelessWidget {
  final String text;
  const _HeaderCell(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: context.colorTextSecondary,
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
      ),
    );
  }
}

class _LapRow extends StatelessWidget {
  final LapResult lap;
  final bool isLast;

  const _LapRow({required this.lap, required this.isLast});

  String _formatDistance(double meters) {
    if (meters >= 1000) {
      return '${(meters / 1000).toStringAsFixed(meters % 1000 == 0 ? 0 : 2)} km';
    }
    return '${meters.toStringAsFixed(0)} m';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(bottom: BorderSide(color: context.colorDivider)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Text(
              '${lap.lapNumber}',
              style: TextStyle(
                color: context.colorTextPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              _formatDistance(lap.cumulativeDistanceMeters),
              style: TextStyle(
                color: context.colorTextSecondary,
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              UnitConverter.formatTime(lap.lapTimeSeconds),
              style: TextStyle(
                color: context.colorTextPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              UnitConverter.formatTime(lap.cumulativeTimeSeconds),
              style: const TextStyle(
                color: AppColors.accent,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
