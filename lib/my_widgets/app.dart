import 'package:flutter/material.dart';
import 'package:quizy/data/questions.dart';
import 'package:quizy/my_widgets/app_intro.dart';
import 'package:quizy/my_widgets/app_questions.dart';
import 'package:quizy/my_widgets/app_result.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<StatefulWidget> createState() {
    return _AppState();
  }
}

class _AppState extends State<App> {
  List<String> selectedAnswers = [];
  String activeScreen = 'app-intro';

  void switchScreen() {
    setState(() {
      activeScreen = 'app-questions';
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);

    if (selectedAnswers.length == questions.length) {
      setState(() {
        //selectedAnswers.clear();
        activeScreen = 'app-result';
      });
    }
  }

  void restartQuiz() {
    setState(() {
      selectedAnswers = [];
      activeScreen = 'app-questions';
    });
  }

  // @override
  // void initState() {
  //   activeScreen = AppIntro(switchScreen);
  //   super.initState();
  // }

  @override
  Widget build(context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 49, 110, 99),
                Color.fromARGB(255, 28, 214, 183),
              ],
              begin: AlignmentGeometry.topLeft,
              end: AlignmentGeometry.bottomRight,
            ),
          ),
          child: Center(
            child: activeScreen == 'app-intro'
                ? AppIntro(switchScreen)
                : activeScreen == 'app-questions'
                ? AppQuestions(chooseAnswer)
                : AppResult(chosenAnswers: selectedAnswers,onRestart: restartQuiz),
          ),
        ),
      ),
    );
  }
}
