import 'question.dart';

class QuizBrain {

  int _questionNumber = 0;


  List<Question> _questionBank = [
    Question('The chemical symbol for water is H2O.', true),
    Question('The Great Wall of China is visible from the Moon with the naked eye.', false),
    Question('A group of crows is called a "murder".', true),
    Question('The planet Mars is known as the Red Planet.', true),
    Question('The square root of 144 is 12.', true),
    Question('Humans have five lungs.', false),
    Question('The study of plants is known as Botany.', true),
    Question('Light travels faster than sound.', true),
    Question('The capital city of Japan is Seoul.', false),
    Question('An equilateral triangle has three sides of equal length.', true),
    Question('The Pacific Ocean is the largest ocean on Earth.', true),
    Question('William Shakespeare wrote the novel "Harry Potter".', false),
  ];


  void nextQuestion() {
    if (_questionNumber < _questionBank.length - 1) {
      _questionNumber++;
    }
  }


  String getQuestionText() {
    return _questionBank[_questionNumber].questionText;
  }


  bool getCorrectAnswer() {
    return _questionBank[_questionNumber].questionAnswer;
  }


  bool isFinished() {
    if (_questionNumber >= _questionBank.length - 1) {
      print('Now returning true'); // Helpful for debugging
      return true;
    } else {
      return false;
    }
  }


  void reset() {
    _questionNumber = 0;
  }
}