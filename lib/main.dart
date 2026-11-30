import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/estatisticas_screen.dart';
import 'screens/dicas_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const EcoHabitosApp());
}

class EcoHabitosApp extends StatelessWidget {
  const EcoHabitosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoHábitos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F8F3),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF5F8F3),
          foregroundColor: Color(0xFF204D27),
          centerTitle: false,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
