import 'package:flutter/material.dart';
import '../widgets/colorful_background.dart';
import '../widgets/back_button_dashboard.dart';

class TrackerScreen extends StatelessWidget {
  const TrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ColorfulBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                BackToDashboardButton(),
                const SizedBox(height: 10),

                Center(
                  child: Text(
                    "Step Tracker Coming Soon!",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
