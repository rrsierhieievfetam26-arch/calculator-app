import 'package:flutter/material.dart';
import 'package:window_manager/window_manager.dart';

import 'screens/calculator_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await windowManager.ensureInitialized();

  const options = WindowOptions(
    title: 'Calculator App',
    size: Size(340, 500),
    minimumSize: Size(320, 450),
    center: true,
  );

  windowManager.waitUntilReadyToShow(
    options,
    () async {
      await windowManager.show();
      await windowManager.focus();
    },
  );

  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor:
            const Color(0xFF2B2B2B),

        colorScheme: const ColorScheme.dark(
          surface: Color(0xFF2B2B2B),
        ),
      ),

      home: const CalculatorScreen(),
    );
  }
}
