import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String input = "";
  String output = "0";

  final List<String> buttons = [
    'C', 'DEL', '%', '/',
    '7', '8', '9', 'x',
    '4', '5', '6', '-',
    '1', '2', '3', '+',
    '0', '.', '='
  ];

  void buttonPressed(String btn) {
    setState(() {
      if (btn == "C") {
        input = "";
        output = "0";
      } else if (btn == "DEL") {
        if (input.isNotEmpty) input = input.substring(0, input.length - 1);
      } else if (btn == "=") {
        output = _calculate(input);
      } else {
        input += btn;
      }
    });
  }

  // Hàm tính toán
  String _calculate(String expr) {
    try {
      expr = expr.replaceAll("x", "*");
      expr = expr.replaceAll("%", "/100");

      List<String> parts = [];
      String number = "";

      for (int i = 0; i < expr.length; i++) {
        final char = expr[i];
        if ("0123456789.".contains(char)) {
          number += char;
        } else {
          if (number.isNotEmpty) {
            parts.add(number);
            number = "";
          }
          parts.add(char);
        }
      }
      if (number.isNotEmpty) parts.add(number);

      if (parts.isEmpty) return "0";

      // nhân chia
      for (int i = 0; i < parts.length; i++) {
        if (parts[i] == "*" || parts[i] == "/") {
          final left = double.parse(parts[i - 1]);
          final right = double.parse(parts[i + 1]);
          final result = parts[i] == "*" ? left * right : left / right;

          parts.removeRange(i - 1, i + 2);
          parts.insert(i - 1, result.toString());
          i = 0;
        }
      }

      // cộng trừ
      double result = double.parse(parts[0]);
      for (int i = 1; i < parts.length; i += 2) {
        final op = parts[i];
        final next = double.parse(parts[i + 1]);

        if (op == "+") result += next;
        if (op == "-") result -= next;
      }

      if (result == result.toInt()) return result.toInt().toString();
      return result.toString();
    } catch (e) {
      return "Lỗi";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,

      // ⭐ CHO GIAO DIỆN NẰM GÓC TRÁI – KHÔNG GIÃN TO
      body: Align(
        alignment: Alignment.topLeft,
        child: Container(
          width: 300,    // ⭐ cố định kích thước
          height: 420,
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, 4),
              )
            ],
          ),

          child: Column(
            children: [
              // màn hình hiển thị
              Container(
                height: 90,
                padding: const EdgeInsets.all(10),
                alignment: Alignment.bottomRight,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.black12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      input,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      output,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // vùng nút bấm
              Expanded(
                child: GridView.count(
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 4,
                  mainAxisSpacing: 6,
                  crossAxisSpacing: 6,
                  childAspectRatio: 1.1,
                  children: buttons.map((btn) {
                    final bool isOp = ['/', 'x', '-', '+', '='].contains(btn);
                    final bool isSpecial = ['C', 'DEL', '%'].contains(btn);

                    return ElevatedButton(
                      onPressed: () => buttonPressed(btn),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isOp
                            ? Colors.blueAccent
                            : isSpecial
                            ? Colors.red.shade100
                            : Colors.grey.shade100,
                        foregroundColor: isOp ? Colors.white : Colors.black87,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 1,
                        textStyle: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      child: Text(btn),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
