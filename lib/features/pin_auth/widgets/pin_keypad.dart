import 'package:flutter/material.dart';

class PinKeypad extends StatelessWidget {
  final ValueChanged<String> onDigit;
  final VoidCallback onBackspace;

  const PinKeypad({
    super.key,
    required this.onDigit,
    required this.onBackspace,
  });

  @override
  Widget build(BuildContext context) {
    const layout = [
      '1', '2', '3', //
      '4', '5', '6', //
      '7', '8', '9', //
      '', '0', 'back', //
    ];
    return SizedBox(
      width: 240,
      height: 320,
      child: GridView.count(
        crossAxisCount: 3,
        children: layout.map((key) {
          if (key.isEmpty) return const SizedBox.shrink();
          if (key == 'back') {
            return IconButton(
              icon: const Icon(Icons.backspace_outlined),
              onPressed: onBackspace,
            );
          }
          return TextButton(
            onPressed: () => onDigit(key),
            child: Text(key, style: const TextStyle(fontSize: 24)),
          );
        }).toList(),
      ),
    );
  }
}
