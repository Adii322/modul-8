// tugas_main.dart
import 'package:flutter/material.dart';
import 'tugas_home.dart';
import 'tugas_tujuan.dart';

void main() {
  runApp(const TugasApp());
}

class TugasApp extends StatelessWidget {
  const TugasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas Modul 8 - Navigasi Argumen',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0081C9)),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const TugasHome(),
        TugasTujuan.routeName: (context) => const TugasTujuan(),
      },
    );
  }
}
