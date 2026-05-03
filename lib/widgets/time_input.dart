import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/theme/app_theme.dart';

class TimeInput extends StatefulWidget {
  final ValueChanged<int?> onTimeChanged;
  final String label;

  const TimeInput({
    super.key,
    required this.onTimeChanged,
    this.label = 'Tiempo',
  });

  @override
  State<TimeInput> createState() => _TimeInputState();
}

class _TimeInputState extends State<TimeInput> {
  final _hController = TextEditingController();
  final _mController = TextEditingController();
  final _sController = TextEditingController();
  final _mFocus = FocusNode();
  final _sFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _hController.addListener(_notify);
    _mController.addListener(_notify);
    _sController.addListener(_notify);
  }

  @override
  void dispose() {
    _hController.dispose();
    _mController.dispose();
    _sController.dispose();
    _mFocus.dispose();
    _sFocus.dispose();
    super.dispose();
  }

  void _notify() {
    final h = int.tryParse(_hController.text) ?? 0;
    final m = int.tryParse(_mController.text);
    final s = int.tryParse(_sController.text);
    if (m == null && s == null && h == 0) {
      widget.onTimeChanged(null);
      return;
    }
    final totalSeconds = h * 3600 + (m ?? 0) * 60 + (s ?? 0);
    widget.onTimeChanged(totalSeconds > 0 ? totalSeconds : null);
  }

  Widget _field({
    required TextEditingController controller,
    required String hint,
    FocusNode? focusNode,
    FocusNode? nextFocus,
  }) {
    return SizedBox(
      width: 60,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        keyboardType: TextInputType.number,
        maxLength: 2,
        textAlign: TextAlign.center,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onChanged: (v) {
          if (v.length == 2 && nextFocus != null) {
            FocusScope.of(context).requestFocus(nextFocus);
          }
        },
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: context.colorTextSecondary),
          counterText: '',
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _field(
          controller: _hController,
          hint: 'HH',
          nextFocus: _mFocus,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Text(':',
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w300,
                  color: context.colorTextSecondary)),
        ),
        _field(
          controller: _mController,
          hint: 'MM',
          focusNode: _mFocus,
          nextFocus: _sFocus,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Text(':',
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w300,
                  color: context.colorTextSecondary)),
        ),
        _field(
          controller: _sController,
          hint: 'SS',
          focusNode: _sFocus,
        ),
      ],
    );
  }
}
