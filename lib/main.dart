import 'package:flutter/material.dart';
import 'screens/dashboard_screen.dart';

void main() {
  runApp(StayFitApp());
}

class StayFitApp extends StatelessWidget {
  const StayFitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StayFit',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Colors.blueAccent,
        fontFamily: 'Roboto',
      ),
      home: DashboardScreen(),
    );
  }
}
