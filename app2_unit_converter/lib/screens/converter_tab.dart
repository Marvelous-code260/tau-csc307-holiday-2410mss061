import 'package:flutter/material.dart';

class ConverterTab extends StatefulWidget {
  const ConverterTab({super.key});

  @override
  State<ConverterTab> createState() => _ConverterTabState();
}

class _ConverterTabState extends State<ConverterTab> {
  final _controller = TextEditingController();
  final Map<String, List<String>> _units = {
    'Temperature': ['°C', '°F'],
    'Length': ['m', 'ft', 'cm'],
    'Weight': ['kg', 'lb'],
  };
  // Size of each unit in metres or kilograms
  final Map<String, double> _factors = {
    'm': 1, 'ft': 0.3048, 'cm': 0.01, 'kg': 1, 'lb': 0.45359237,
  };
  String _category = 'Temperature';
  String _from = '°C';
  String _to = '°F';

  String? _validate(String? text) {
    final value = double.tryParse(text?.trim() ?? '');
    if (value == null || !value.isFinite) return 'Enter a valid number';
    if (_category != 'Temperature' && value < 0) {
      return 'Value cannot be negative';
    }
    return null;
  }

  String get _result {
    if (_validate(_controller.text) != null) return '-';
    final value = double.parse(_controller.text.trim());
    double result;
    if (_from == _to) {
      result = value;
    } else if (_from == '°C') {
      result = value * 9 / 5 + 32;
    } else if (_from == '°F') {
      result = (value - 32) * 5 / 9;
    } else {
      result = value * _factors[_from]! / _factors[_to]!;
    }
    return '${result.toStringAsFixed(2)} $_to';
  }

  Widget _unitPicker(String value, ValueChanged<String> onPick) {
    return DropdownButton<String>(
      value: value,
      items: _units[_category]!
          .map((u) => DropdownMenuItem(value: u, child: Text(u)))
          .toList(),
      onChanged: (u) => setState(() => onPick(u!)),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          SegmentedButton<String>(
            showSelectedIcon: false,
            segments: _units.keys
                .map((c) => ButtonSegment(value: c, label: Text(c)))
                .toList(),
            selected: {_category},
            onSelectionChanged: (choice) => setState(() {
              _category = choice.first;
              _from = _units[_category]![0];
              _to = _units[_category]![1];
            }),
          ),
          const SizedBox(height: 20),
          TextFormField(
            controller: _controller,
            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
              signed: true,
            ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: _validate,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              labelText: 'Value',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _unitPicker(_from, (u) => _from = u),
              const Icon(Icons.arrow_forward),
              _unitPicker(_to, (u) => _to = u),
            ],
          ),
          const SizedBox(height: 24),
          Text(_result, style: Theme.of(context).textTheme.headlineMedium),
        ],
      ),
    );
  }
}
