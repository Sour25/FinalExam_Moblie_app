import 'package:flutter/material.dart';

class KhmerFilterCheckbox extends StatelessWidget {
  final bool value;
  final Function(bool) onChanged;

  const KhmerFilterCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(value: value, onChanged: (v) => onChanged(v!)),
        const Text("Only Khmer restaurants"),
      ],
    );
  }
}
