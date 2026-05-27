import 'package:flutter/material.dart';

class AppIntro extends StatelessWidget {
  const AppIntro(this.startQuiz,{super.key});

  final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 30,
      children: [
        Image.asset(
          'assets/icons8-quizlet-50.png', 
          width: 50,
          color: const Color.fromARGB(175, 0, 0, 0),
        ),
        const Text(
          'Quizy',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 0, 0, 0),
          ),
        ),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            foregroundColor: Color.fromARGB(255, 0, 0, 0)
          ),
          onPressed: startQuiz,
          icon: const Icon(Icons.arrow_right_alt),
          label: const Text(
          'start quiz'
          ),
        )
      ],
    );
  }
}
