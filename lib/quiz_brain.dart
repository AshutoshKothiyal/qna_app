import 'package:flutter/material.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import 'Question.dart';
import 'dart:math';

class QuizBrain {
  int _qno = 0;
  int correct = 0;

  void reset() {
    _qno = 0;
    correct = 0;
    _questionBank.shuffle(Random());

  }

  void showalert(BuildContext context, int correct, VoidCallback onReset) {
    Alert(
      context: context,
      type: AlertType.success,
      title: "✅ Quiz Complete!",
      desc: "You have completed the quiz!\nCorrect Answers - $correct",
      buttons: [

        DialogButton(
          child: Text("Restart", style: TextStyle(color: Colors.white)),
          onPressed: () {
            Navigator.pop(context);
            onReset();
          },
        ),
      ],
    ).show();
  }

  final List<Question> _questionBank = [
    Question('You can lead the cow downstairs and upstairs', false),
    Question('Approximately one quarter of human bones are in the feet', true),
    Question("A slug's bone is green", true),
    Question('Lightning never strikes in the same place twice', false),
    Question('Bananas grow on trees', false),
    Question('The Great Wall of China is visible from space', false),
    Question('Octopuses have three hearts', true),
    Question('Goldfish only have a three-second memory', false),
    Question('Humans share about 60% of their DNA with bananas', true),
    Question('Vikings wore horned helmets', false),
    Question('Water boils at 100°C at all altitudes', false),
    Question('Some turtles can breathe through their butts', true),
    Question('Mount Everest is the closest point on Earth to the Moon', false),
  ];

  void nextQuestion(BuildContext context, int correct, VoidCallback onReset) {
    if (_qno < _questionBank.length - 1) {
      _qno++;
    } else {
      showalert(context, correct, onReset);
    }
  }

  String getQuestionText() {
    return _questionBank[_qno].questionText;
  }

  bool getQuestionAns() {
    return _questionBank[_qno].questionAnswer;
  }
}
