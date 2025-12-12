import 'package:flutter/material.dart';
import '../widgets/colorful_background.dart';
import '../widgets/back_button_dashboard.dart';

class GoalsScreen extends StatefulWidget {
  const GoalsScreen({super.key});

  @override
  _GoalsScreenState createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> {
  final TextEditingController controller = TextEditingController();
  List<String> goals = [];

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

                Text("Set Your Fitness Goals",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),

                const SizedBox(height: 20),

                TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    labelText: "Enter Goal",
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),

                const SizedBox(height: 10),

                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      goals.add(controller.text);
                      controller.clear();
                    });
                  },
                  child: Text("Add Goal"),
                ),

                const SizedBox(height: 20),

                Expanded(
                  child: ListView.builder(
                    itemCount: goals.length,
                    itemBuilder: (_, i) => ListTile(
                      title: Text(goals[i]),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
