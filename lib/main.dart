import 'package:against/splash.dart';
import 'package:against/store.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await store.load();
  runApp(const MyApp());
}

ThemeData _theme(Brightness b) {
  final dark = b == Brightness.dark;
  final base = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF00897B),
      brightness: b,
    ).copyWith(
      primary: const Color(0xFF00897B),
      onPrimary: Colors.white,
      surface: dark ? const Color(0xFF1C2024) : Colors.white,
      error: const Color(0xFFE06666),
    ),
    scaffoldBackgroundColor:
        dark ? const Color(0xFF121417) : const Color(0xFFF7F9FA),
  );
  return base.copyWith(textTheme: GoogleFonts.cairoTextTheme(base.textTheme));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: store,
        builder: (_, __) => MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: _theme(Brightness.light),
          darkTheme: _theme(Brightness.dark),
          themeMode: store.dark ? ThemeMode.dark : ThemeMode.light,
          home: const SplashPage(),
        ),
      );
}
