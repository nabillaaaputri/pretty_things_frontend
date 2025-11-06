import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';

void main() {
  runApp(const PrettyThingsApp());
}

class PrettyThingsApp extends StatelessWidget {
  const PrettyThingsApp({super.key});

  @override
  Widget build(BuildContext context) {
    final background = const Color(0xFFFCE4EC);
    final primary = const Color(0xFFF8BBD0);
    final text = const Color(0xFF4A148C);

    return MaterialApp(
      title: 'PrettyThings',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: background,
        primaryColor: primary,
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(
          Theme.of(context).textTheme.apply(
                bodyColor: text,
                displayColor: text,
              ),
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          primary: primary,
          secondary: primary,
        ),
      ),
      routes: {
        '/': (context) => const LoginScreen(),
        '/dashboard': (context) => const DashboardScreen(),
      },
      initialRoute: '/',
    );
  }
}
