import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget {
  const AnswerButton(this.text, this.onTab, {super.key});

  final String text;
  final void Function() onTab;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 40),
        foregroundColor: Colors.black,
        backgroundColor: const Color.fromARGB(29, 28, 214, 183),
      ),
      onPressed: onTab,
      child: Text(text, textAlign: TextAlign.center),
    );
  }
}
