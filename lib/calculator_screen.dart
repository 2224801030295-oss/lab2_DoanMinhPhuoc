import 'package:flutter/material.dart';

void main() => runApp(const CalculatorApp());

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: "Roboto",
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = '0';
  String _equation = '';
  double _num1 = 0;
  double _num2 = 0;
  String _operation = '';
  bool _showResult = false;

  // ------------------------------------------------
  // Logic xử lý nút bấm
  // ------------------------------------------------
  void buttonPress(String value) {
    setState(() {
      if (value == 'C') {
        _display = '0';
        _equation = '';
        _num1 = 0;
        _num2 = 0;
        _operation = '';
        _showResult = false;
        return;
      }

      if (value == 'CE') {
        if (_display.length > 1) {
          _display = _display.substring(0, _display.length - 1);
        } else {
          _display = '0';
        }
        return;
      }

      if (value == '%') {
        double num = double.tryParse(_display) ?? 0;
        _display = (num / 100).toString();
        return;
      }

      if ("+-×÷".contains(value)) {
        _num1 = double.tryParse(_display) ?? 0;
        _operation = value;
        _equation = "$_display $value";
        _display = '0';
        _showResult = false;
        return;
      }

      if (value == '=') {
        _num2 = double.tryParse(_display) ?? 0;

        double result = 0;

        switch (_operation) {
          case '+':
            result = _num1 + _num2;
            break;
          case '-':
            result = _num1 - _num2;
            break;
          case '×':
            result = _num1 * _num2;
            break;
          case '÷':
            if (_num2 == 0) {
              _display = "Error";
              return;
            }
            result = _num1 / _num2;
            break;
        }

        _equation = "$_num1 $_operation $_num2 =";
        _display = result.toString();
        _showResult = true;
        return;
      }

      if (value == '.') {
        if (!_display.contains('.')) _display += '.';
        return;
      }

      if (_display == '0' || _showResult) {
        _display = value;
        _showResult = false;
      } else {
        _display += value;
      }
    });
  }

  // ------------------------------------------------
  // Widget nút bấm hiện đại
  // ------------------------------------------------
  Widget calcButton(String text, {Color? bgColor, double flex = 1}) {
    return Expanded(
      flex: flex.toInt(),
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Material(
          color: bgColor ?? const Color(0xFF333333),
          borderRadius: BorderRadius.circular(22),
          child: InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: () => buttonPress(text),
            child: Container(
              height: 70,
              alignment: Alignment.center,
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 30,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ------------------------------------------------
  // UI — Đưa về góc PHẢI, đẹp hơn
  // ------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topRight,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(0, 40, 20, 0),

        child: Container(
          width: 340,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1D1D1D),
            borderRadius: BorderRadius.circular(26),
            boxShadow: [
              BoxShadow(
                color: Colors.white.withValues(alpha: 0.08), // FIX DEPRECATED
                blurRadius: 18,
                spreadRadius: 0,
                offset: const Offset(2, 4),
              )
            ],
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Phương trình
              Text(
                _equation,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.grey[400],
                ),
              ),

              const SizedBox(height: 10),

              // Kết quả
              Text(
                _display,
                style: const TextStyle(
                  fontSize: 52,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              // Bàn phím hiện đại
              Row(
                children: [
                  calcButton("C", bgColor: Colors.red),
                  calcButton("CE"),
                  calcButton("%"),
                  calcButton("÷", bgColor: Colors.orange),
                ],
              ),

              Row(
                children: [
                  calcButton("7"),
                  calcButton("8"),
                  calcButton("9"),
                  calcButton("×", bgColor: Colors.orange),
                ],
              ),

              Row(
                children: [
                  calcButton("4"),
                  calcButton("5"),
                  calcButton("6"),
                  calcButton("-", bgColor: Colors.orange),
                ],
              ),

              Row(
                children: [
                  calcButton("1"),
                  calcButton("2"),
                  calcButton("3"),
                  calcButton("+", bgColor: Colors.orange),
                ],
              ),

              Row(
                children: [
                  calcButton("0", flex: 2),
                  calcButton("."),
                  calcButton("=", bgColor: Colors.teal),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
