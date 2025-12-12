import 'package:flutter/material.dart';
import '../widgets/colorful_background.dart';
import '../widgets/back_button_dashboard.dart';

class ExercisesScreen extends StatelessWidget {
  const ExercisesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ColorfulBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              BackToDashboardButton(),
              const SizedBox(height: 10),

              Text("Recommended Exercises",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),

              const SizedBox(height: 20),

              _exerciseTile("Push Ups", "A basic strength exercise"),
              _exerciseTile("Jumping Jacks", "Good for warm-ups"),
              _exerciseTile("Squats", "Strengthens legs"),
              _exerciseTile("Plank", "Core stability"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _exerciseTile(String title, String subtitle) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.85),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Icon(Icons.fitness_center, size: 35),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text(subtitle),
            ],
          )
        ],
      ),
    );
  }
}
