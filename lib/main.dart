import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const SkillApp());
}

class SkillApp extends StatelessWidget {
  const SkillApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sports Skill Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto', 
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
