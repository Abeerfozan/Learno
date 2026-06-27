import 'package:flutter/material.dart';
import 'screens/grades.dart';

void main() {
  runApp(const LearnoApp());
}

class LearnoApp extends StatelessWidget {
  const LearnoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GradesScreen(),
    );
  }
}
