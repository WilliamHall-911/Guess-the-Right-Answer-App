import 'package:flutter/material.dart';
import 'package:guess_the_right_answer/app_brain.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

AppBrain appBrain =
    AppBrain(); // i created an object that has Appbrain's class properties

void main() {
  runApp(ExamApp());
}

class ExamApp extends StatelessWidget {
  // extends refers to Inhertiance (OOP)
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Guess the Right Answer',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.grey,
        ),
        body: Padding(padding: const EdgeInsets.all(20.0), child: ExamPage()),
      ),
    );
  }
}

class ExamPage extends StatefulWidget {
  @override
  State<ExamPage> createState() => _ExamPageState();
}

class _ExamPageState extends State<ExamPage> {
  List<Padding> answerResult = [];
  int UserScore = 0;
  bool enableButton = true;

  void checkAnswer(bool whatUserPick) {
    bool rightanswer = appBrain.getQuestionAnswer();
    setState(() {
      if (rightanswer == whatUserPick) {
        UserScore++;
        answerResult.add(
          Padding(
            padding: const EdgeInsets.all(3.0),
            child: Icon(Icons.thumb_up, color: Colors.green),
          ),
        );
      } else {
        answerResult.add(
          Padding(
            padding: const EdgeInsets.all(3.0),
            child: Icon(Icons.thumb_down, color: Colors.red),
          ),
        );
      }
    });

    if (appBrain.isFinished() == true) {
      enableButton = false;
      Future.delayed(Duration(milliseconds: 500), () {
        Alert(
          context: context,
          title: "End of the test",
          desc: "Your score is $UserScore/${appBrain.getQuestionsCount()}",
          buttons: [
            DialogButton(
              child: Text(
                "Try again",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              onPressed: () => Navigator.pop(context),
              width: 120,
            ),
          ],
        ).show();
        setState(() {
          answerResult = [];
          UserScore = 0;
          enableButton = true;
        });

        appBrain.resetToTheFirstQuestion();
      });
    } else {
      appBrain.nextQuestion();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(children: answerResult),
        Expanded(
          flex:
              5, // i gave this expanded 4 times the size of the other expanded (1)
          child: Column(
            children: [
              Image.asset(
                appBrain.getQuestionImage(),
              ), // ! says that im sure it is not null because in the consrtrcutor ? is nullable
              SizedBox(height: 20.0),
              Text(
                appBrain.getQuestionText(),
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24.0),
              ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0),
            child: TextButton(
              style: TextButton.styleFrom(backgroundColor: Colors.deepPurple),
              onPressed: enableButton
                  ? () {
                      checkAnswer(true);
                    }
                  : null,
              child: Text(
                'True',
                style: TextStyle(color: Colors.white, fontSize: 22.0),
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.deepOrangeAccent,
              ),
              onPressed: enableButton
                  ? () {
                      checkAnswer(false);
                    }
                  : null,
              child: Text(
                'False',
                style: TextStyle(color: Colors.white, fontSize: 22.0),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
