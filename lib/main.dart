import 'package:flutter/material.dart';
import 'screens/home_page.dart';

void main() {
  runApp(const AlphaServiceApp());
}

class AlphaServiceApp extends StatelessWidget {
  const AlphaServiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Alpha Service',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueAccent,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
