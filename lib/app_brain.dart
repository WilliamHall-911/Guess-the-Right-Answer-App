import 'package:guess_the_right_answer/question.dart';

class AppBrain {
  int _questionNumber = 0; // the beginning of the first object in the list

  final List<Question> _questionsBank = [
    // _ is om het veilig te maken 'encapsulation'
    Question(
      q: 'The number of the planets in our Solar System is 8.',
      i: 'images/image-1.jpg',
      a: true,
    ),
    Question(
      q: 'Cats are carnivorous(meat-eating) animals.',
      i: 'images/image-2.jpg',
      a: true,
    ),
    Question(
      q: 'China is located in Africa.',
      i: 'images/image-3.jpg',
      a: false,
    ),
    Question(
      q: 'The Earth is flat and not spherical.',
      i: 'images/image-4.jpg',
      a: false,
    ),
    Question(
      q: 'The humans can stay alive even if they stopped eating meat.',
      i: 'images/image-5.jpg',
      a: true,
    ),
    Question(
      q: 'The sun turns around the earth and the earth around the moon.',
      i: 'images/image-6.jpg',
      a: false,
    ),
    Question(q: 'Animals do not feel pain.', i: 'images/image-7.jpg', a: false),
    Question(
      q: 'Honey never spoils and can last for thousands of years.',
      i: 'images/image-8.jpg',
      a: true,
    ),
    Question(
      q: 'The Amazon is the largest rainforest in the world.',
      i: 'images/image-9.jpg',
      a: true,
    ),
    Question(
      q: 'Lightning is hotter than the surface of the sun.',
      i: 'images/image-10.jpg',
      a: true,
    ),
  ];

  void nextQuestion() {
    if (_questionNumber < _questionsBank.length - 1) {
      //  if (_questionNumber < 6)
      _questionNumber++;
    }
  }

  int getQuestionsCount() {
    return _questionsBank.length;
  }

  String getQuestionText() {
    // new function/methode bc we encapsuled the code using _ (rule 4))
    return _questionsBank[_questionNumber].questionText!;
  }

  String getQuestionImage() {
    // new function/methode bc we encapsuled the code using _ (rule 4))
    return _questionsBank[_questionNumber].questionImage!;
  }

  bool getQuestionAnswer() {
    // new function/methode bc we encapsuled the code using _ (rule 4))
    return _questionsBank[_questionNumber].questionAnswer!;
  }

  bool isFinished() {
    if (_questionNumber >= _questionsBank.length - 1) {
      return true;
    } else {
      return false;
    }
  }

  void resetToTheFirstQuestion() {
    _questionNumber = 0;
  }
}
