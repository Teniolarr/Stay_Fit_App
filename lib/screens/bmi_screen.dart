import 'package:flutter/material.dart';
import '../widgets/colorful_background.dart';
import '../widgets/back_button_dashboard.dart';
import '../services/bmi_service.dart';

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  _BMIScreenState createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  final height = TextEditingController();
  final weight = TextEditingController();
  String result = "";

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

                Text("BMI Calculator",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),

                const SizedBox(height: 20),

                TextField(
                  controller: height,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Height (cm)",
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: weight,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Weight (kg)",
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () {
                    double bmi = BMIService.calculateBMI(
                      double.parse(height.text),
                      double.parse(weight.text),
                    );
                    setState(() {
                      result = "Your BMI is ${bmi.toStringAsFixed(2)}";
                    });
                  },
                  child: Text("Calculate"),
                ),

                const SizedBox(height: 20),

                Text(result, style: TextStyle(fontSize: 22)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
