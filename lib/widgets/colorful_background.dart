import 'package:flutter/material.dart';

class ColorfulBackground extends StatelessWidget {
  final Widget child;
  const ColorfulBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFFff9a9e),
            Color(0xFFfad0c4),
            Color(0xFFfad0c4),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: child,
    );
  }
}
