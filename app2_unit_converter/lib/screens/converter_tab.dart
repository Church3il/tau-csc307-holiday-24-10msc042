import 'package:flutter/material.dart';

class ConverterTab extends StatefulWidget {
  const ConverterTab({super.key});
  @override
  State<ConverterTab> createState() => _ConverterTabState();
}

class _ConverterTabState extends State<ConverterTab> {
  final controller = TextEditingController();
  static const options = [
    '°C to °F', '°F to °C', 'm to ft', 'ft to m', 'm to cm', 'kg to lb', 'lb to kg'
  ];
  String choice = options.first;

  String get result {
    final x = double.tryParse(controller.text.trim());
    if (x == null || !x.isFinite) return 'Enter a number';
    if (!choice.startsWith('°') && x < 0) return 'Value cannot be negative';
    final y = switch (choice) {
      '°C to °F' => x * 9 / 5 + 32,
      '°F to °C' => (x - 32) * 5 / 9,
      'm to ft' => x * 3.28084,
      'ft to m' => x / 3.28084,
      'm to cm' => x * 100,
      'kg to lb' => x * 2.20462,
      _ => x / 2.20462,
    };
    return '${y.toStringAsFixed(2)} ${choice.split(' to ').last}';
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        DropdownButton<String>(
          value: choice,
          isExpanded: true,
          items: [for (final o in options) DropdownMenuItem(value: o, child: Text(o))],
          onChanged: (v) => setState(() => choice = v!),
        ),
        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
          decoration: const InputDecoration(labelText: 'Value'),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 16),
        Text(result, style: const TextStyle(fontSize: 24)),
      ],
    );
  }
}
