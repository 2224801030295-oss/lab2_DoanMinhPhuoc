import 'package:flutter/material.dart';
import 'calculator_screen.dart';

/// Hàm main – điểm bắt đầu của ứng dụng Flutter
void main() {
  runApp(const CalculatorApp());
}

/// Widget gốc của ứng dụng Calculator
class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Tiêu đề ứng dụng
      title: 'Simple Calculator',

      // Tắt banner "DEBUG" ở góc phải trên
      debugShowCheckedModeBanner: false,

      // Cấu hình giao diện chung cho toàn bộ app
      theme: ThemeData(
        useMaterial3: true,

        // Font theo yêu cầu đề bài
        fontFamily: 'Roboto',

        // Màu nền của toàn bộ ứng dụng
        scaffoldBackgroundColor: const Color(0xFF2D3142),

        // Bộ màu chủ đạo theo thiết kế Figma
        colorScheme: ColorScheme.light(
          // Màu chính (Primary)
          primary: const Color(0xFF2D3142),

          // Màu phụ (Secondary)
          secondary: const Color(0xFF4F5D75),

          // Màu nhấn cho nút chức năng (Accent)
          tertiary: const Color(0xFFEF8354),
        ),
      ),

      // Màn hình chính của ứng dụng
      home: const CalculatorScreen(),
    );
  }
}
