import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'services/language_service.dart';

void main() {
  runApp(const TelebirrApp());
}

class TelebirrApp extends StatelessWidget {
  const TelebirrApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: LanguageService.instance,
      builder: (context, _) => MaterialApp(
        title: 'telebirr S',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          fontFamily: 'Roboto',
          scaffoldBackgroundColor: const Color(0xFFEFF4E8),
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4CAF50)),
        ),
        home: LoginScreen(),
      ),
    );
  }
}
