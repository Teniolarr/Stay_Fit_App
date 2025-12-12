import 'package:flutter/material.dart';
import '../screens/dashboard_screen.dart';

class BackToDashboardButton extends StatelessWidget {
  const BackToDashboardButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 26),
      onPressed: () {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => DashboardScreen()),
          (route) => false,
        );
      },
    );
  }
}
