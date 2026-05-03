import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/theme/app_theme.dart';

class PaceInput extends StatefulWidget {
  final ValueChanged<int?> onPaceChanged;
  final String unit;

  const PaceInput({
    super.key,
    required this.onPaceChanged,
    required this.unit,
  });

  @override
  State<PaceInput> createState() => _PaceInputState();
}

class _PaceInputState extends State<PaceInput> {
  final _mController = TextEditingController();
  final _sController = TextEditingController();
  final _sFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _mController.addListener(_notify);
    _sController.addListener(_notify);
  }

  @override
  void dispose() {
    _mController.dispose();
    _sController.dispose();
    _sFocus.dispose();
    super.dispose();
  }

  void _notify() {
    final m = int.tryParse(_mController.text);
    final s = int.tryParse(_sController.text);
    if (m == null && s == null) {
      widget.onPaceChanged(null);
      return;
    }
    final totalSeconds = (m ?? 0) * 60 + (s ?? 0);
    widget.onPaceChanged(totalSeconds > 0 ? totalSeconds : null);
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
          controller: _mController,
          hint: 'MM',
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
        const SizedBox(width: 10),
        Text(
          widget.unit,
          style: TextStyle(
            color: context.colorTextSecondary,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
