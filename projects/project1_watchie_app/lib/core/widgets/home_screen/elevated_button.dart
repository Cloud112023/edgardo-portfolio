import 'package:flutter/material.dart';

class ElevetedButtonWidget extends StatelessWidget {
  const ElevetedButtonWidget({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: ElevatedButton(
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(
            const Color.fromARGB(0, 255, 255, 255),
          ),
          foregroundColor: WidgetStatePropertyAll(
            const Color.fromARGB(255, 255, 255, 255),
          ),
          shadowColor: WidgetStatePropertyAll(
            const Color.fromARGB(0, 255, 255, 255),
          ),
          overlayColor: WidgetStatePropertyAll(
            const Color.fromARGB(255, 255, 255, 255),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(16),
              side: BorderSide(color: Colors.white),
            ),
          ),
        ),
        onPressed: () {},
        child: Text(text),
      ),
    );
  }
}
