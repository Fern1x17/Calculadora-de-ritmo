import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../l10n/app_strings.dart';
import '../models/distance_option.dart';
import '../models/measurement_system.dart';
import '../core/theme/app_theme.dart';

class DistanceSelector extends StatefulWidget {
  final List<DistanceOption> options;
  final MeasurementSystem system;
  final AppStrings strings;
  final ValueChanged<double?> onDistanceChanged;
  final int initialIndex;

  const DistanceSelector({
    super.key,
    required this.options,
    required this.system,
    required this.strings,
    required this.onDistanceChanged,
    this.initialIndex = 0,
  });

  @override
  State<DistanceSelector> createState() => _DistanceSelectorState();
}

class _DistanceSelectorState extends State<DistanceSelector> {
  late int _selectedIndex;
  final TextEditingController _customController = TextEditingController();

  bool get _isCustomSelected => widget.options[_selectedIndex].isCustom;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
    _customController.addListener(_onCustomChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _notifyDistance();
    });
  }

  @override
  void dispose() {
    _customController.removeListener(_onCustomChanged);
    _customController.dispose();
    super.dispose();
  }

  void _onCustomChanged() {
    if (mounted && _isCustomSelected) _notifyDistance();
  }

  void _selectOption(int index) {
    setState(() => _selectedIndex = index);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _notifyDistance();
    });
  }

  void _notifyDistance() {
    final option = widget.options[_selectedIndex];
    if (option.isCustom) {
      final raw =
          double.tryParse(_customController.text.replaceAll(',', '.'));
      widget.onDistanceChanged(
        (raw != null && raw > 0)
            ? (widget.system.isMetric ? raw : raw * 1609.344)
            : null,
      );
    } else {
      widget.onDistanceChanged(option.meters);
    }
  }

  @override
  void didUpdateWidget(covariant DistanceSelector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.system != widget.system && _isCustomSelected) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _notifyDistance();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(widget.options.length, (i) {
              final selected = i == _selectedIndex;
              return Padding(
                padding: EdgeInsets.only(left: i == 0 ? 0 : 8),
                child: _DistanceChip(
                  label: widget.options[i].label,
                  selected: selected,
                  onTap: () => _selectOption(i),
                ),
              );
            }),
          ),
        ),
        if (_isCustomSelected) ...[
          const SizedBox(height: 12),
          TextField(
            controller: _customController,
            keyboardType:
                const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[\d,.]')),
            ],
            decoration: InputDecoration(
              labelText: widget.strings.customDistanceLabel(widget.system.isMetric),
              suffixText: widget.system.isMetric ? 'm' : 'mi',
            ),
          ),
        ],
      ],
    );
  }
}

class _DistanceChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _DistanceChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.accent : context.colorChipUnselected,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected
                ? AppColors.chipSelectedText
                : context.colorTextSecondary,
            fontSize: 13,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
