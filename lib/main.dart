import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Amount Calculator')),
        body: Padding(padding: EdgeInsets.all(16.0), child: AmountCalculator()),
      ),
    ),
  );
}

class AmountCalculator extends StatefulWidget {
  const AmountCalculator({super.key});

  @override
  _AmountCalculatorState createState() => _AmountCalculatorState();
}

class _AmountCalculatorState extends State<AmountCalculator> {
  final NumberFormat _formatter = NumberFormat('#,##0', 'en_US');

  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();
  final TextEditingController _controller3 = TextEditingController();

  int _total = 0;

  @override
  void initState() {
    super.initState();
    _controller1.addListener(_calculateTotal);
    _controller2.addListener(_calculateTotal);
    _controller3.addListener(_calculateTotal);
  }

  void _calculateTotal() {
    int value1 = _parse(_controller1.text);
    int value2 = _parse(_controller2.text);
    int value3 = _parse(_controller3.text);

    setState(() {
      _total = value1 + value2 + value3;
    });

    // Format fields after user input
    _applyFormatting(_controller1);
    _applyFormatting(_controller2);
    _applyFormatting(_controller3);
  }

  int _parse(String text) {
    return int.tryParse(text.replaceAll(',', '')) ?? 0;
  }

  void _applyFormatting(TextEditingController controller) {
    String clean = controller.text.replaceAll(',', '');
    if (clean.isEmpty) return;
    int? value = int.tryParse(clean);
    if (value == null) return;

    final newText = _formatter.format(value);
    if (controller.text != newText) {
      controller.value = TextEditingValue(
        text: newText,
        selection: TextSelection.collapsed(offset: newText.length),
      );
    }
  }

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    _controller3.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildField(_controller1, 'Enter amount 1'),
        SizedBox(height: 10),
        _buildField(_controller2, 'Enter amount 2'),
        SizedBox(height: 10),
        _buildField(_controller3, 'Enter amount 3'),
        SizedBox(height: 20),
        Text(
          'Total: ${_formatter.format(_total)}',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildField(TextEditingController controller, String label) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(),
      ),
    );
  }
}
