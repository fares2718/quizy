import 'package:flutter/material.dart';
import 'package:quizy/my_widgets/answer_button.dart';
import 'package:quizy/data/questions.dart';
import 'package:quizy/models/app_question.dart';

class AppQuestions extends StatefulWidget {
  const AppQuestions(this.onSelectAnswer, {super.key});

  final void Function(String) onSelectAnswer;

  @override
  State<StatefulWidget> createState() {
    return _AppQuestionsState();
  }
}

class _AppQuestionsState extends State<AppQuestions> {
  int currentQuestionIndex = 0;

  @override
  Widget build(context) {
    final AppQuestion currentQuestion = questions[currentQuestionIndex];

    void answerQuestion(String selectedAnswer) {
      widget.onSelectAnswer(selectedAnswer);
      setState(() {
        if (currentQuestionIndex < questions.length - 1) {
          currentQuestionIndex++;
        }
      });
    }

    return Container(
      margin: const EdgeInsets.all(40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            currentQuestion.text,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: const Color.fromARGB(154, 0, 0, 0),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 30),
          // for(int i = 0 ; i < currentQuestion.answers.length ; i++)
          //   AnswerButton(currentQuestion.answers[i], (){})
          ...currentQuestion.getShuffledAnswers().map((answer) {
            return Container(
              margin: EdgeInsets.all(5),
              child: AnswerButton(answer, () {
                answerQuestion(answer);
              }),
            );
          }),
        ],
      ),
    );
  }
}
