import 'dart:io';

class Question {
  String question;
  List<String> options;
  String correctAnswer;

  Question({
    required this.question,
    required this.options,
    required this.correctAnswer,
  });
}

class Quiz {
  List<Question> questions = [];
  int score = 0;
  int currentQuestionIndex = 0;

  void addQuestion(Question question) {
    questions.add(question);
  }

  void startQuiz() {
    if (questions.isEmpty) {
      print('No questions added!');
      return;
    }

    score = 0;
    currentQuestionIndex = 0;

    for (int i = 0; i < questions.length; i++) {
      currentQuestionIndex = i;
      displayQuestion();
      getUserAnswer();
    }

    displayScore();
  }

  void displayQuestion() {
    Question q = questions[currentQuestionIndex];
    print('\n--- Question ${currentQuestionIndex + 1} ---');
    print(q.question);
    for (int i = 0; i < q.options.length; i++) {
      print('${i + 1}. ${q.options[i]}');
    }
  }

  void getUserAnswer() {
    stdout.write('Your answer (1-${questions[currentQuestionIndex].options.length}): ');
    String? input = stdin.readLineSync();

    if (input != null) {
      try {
        int answerIndex = int.parse(input) - 1;
        if (answerIndex >= 0 && answerIndex < questions[currentQuestionIndex].options.length) {
          String selectedAnswer = questions[currentQuestionIndex].options[answerIndex];
          if (selectedAnswer == questions[currentQuestionIndex].correctAnswer) {
            print('✓ Correct!');
            score++;
          } else {
            print('✗ Wrong! Correct answer: ${questions[currentQuestionIndex].correctAnswer}');
          }
        } else {
          print('Invalid option!');
        }
      } catch (e) {
        print('Invalid input!');
      }
    }
  }

  void displayScore() {
    print('\n========== QUIZ COMPLETED ==========');
    print('Final Score: $score/${questions.length}');
    double percentage = (score / questions.length) * 100;
    print('Percentage: ${percentage.toStringAsFixed(2)}%');
    print('====================================\n');
  }
}

void main() {
  Quiz quiz = Quiz();

  // Add questions
  quiz.addQuestion(Question(
    question: 'What is the capital of France?',
    options: ['London', 'Paris', 'Berlin', 'Madrid'],
    correctAnswer: 'Paris',
  ));

  quiz.addQuestion(Question(
    question: 'Which planet is known as the Red Planet?',
    options: ['Venus', 'Mars', 'Jupiter', 'Saturn'],
    correctAnswer: 'Mars',
  ));

  quiz.addQuestion(Question(
    question: 'What is the largest ocean on Earth?',
    options: ['Atlantic', 'Indian', 'Pacific', 'Arctic'],
    correctAnswer: 'Pacific',
  ));

  quiz.addQuestion(Question(
    question: 'Who wrote "Romeo and Juliet"?',
    options: ['Jane Austen', 'Mark Twain', 'William Shakespeare', 'Charles Dickens'],
    correctAnswer: 'William Shakespeare',
  ));

  // Start the quiz
  print('===== Welcome to the Quiz App =====');
  quiz.startQuiz();
}
