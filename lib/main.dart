import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(CommaTextFieldApp());
}

class CommaTextFieldApp extends StatelessWidget {
  const CommaTextFieldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Comma TextFormField',
      home: Scaffold(
        appBar: AppBar(title: Text('Comma TextFormField')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: CommaTextField(),
        ),
      ),
    );
  }
}

class CommaTextField extends StatefulWidget {
  const CommaTextField({super.key});

  @override
  _CommaTextFieldState createState() => _CommaTextFieldState();
}

class _CommaTextFieldState extends State<CommaTextField> {
  final TextEditingController _controller = TextEditingController();
  final NumberFormat _formatter = NumberFormat('#,##0', 'en_US');

  @override
  void initState() {
    super.initState();

    _controller.addListener(() {
      final currentText = _controller.text.replaceAll(',', '');

      if (currentText.isEmpty) return;

      final value = int.tryParse(currentText);
      if (value == null) return;

      final newText = _formatter.format(value);

      if (newText != _controller.text) {
        final cursorPos = newText.length;
        _controller.value = TextEditingValue(
          text: newText,
          selection: TextSelection.collapsed(offset: cursorPos),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  int getRawValue() {
    return int.tryParse(_controller.text.replaceAll(',', '')) ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: _controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: 'Enter amount',
            border: OutlineInputBorder(),
          ),
        ),
        SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            final raw = getRawValue();
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Raw number: $raw')));
          },
          child: Text('Get Raw Number'),
        ),
      ],
    );
  }
}
