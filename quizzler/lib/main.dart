import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quizzler',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const QuizPage(),
    );
  }
}

class QuizQuestion {
  const QuizQuestion({required this.question, required this.answer});

  final String question;
  final bool answer;
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final List<QuizQuestion> _questions = const [
    QuizQuestion(
      question:
          'Flutter cho phép build app chạy trên Android, iOS, web và desktop.',
      answer: true,
    ),
    QuizQuestion(
      question: 'React Native dùng Java/Kotlin để viết UI chính.',
      answer: false,
    ),
    QuizQuestion(
      question: 'API là giao diện giúp các hệ thống giao tiếp với nhau.',
      answer: true,
    ),
    QuizQuestion(
      question: 'Git chỉ dùng để lưu code ở máy local, không có lịch sử commit.',
      answer: false,
    ),
    QuizQuestion(
      question: 'Firebase có thể cung cấp Authentication và Cloud Firestore.',
      answer: true,
    ),
    QuizQuestion(
      question: 'HTTP status 200 nghĩa là request thành công.',
      answer: true,
    ),
    QuizQuestion(
      question: 'REST API luôn bắt buộc trả về dữ liệu dạng XML, không dùng JSON.',
      answer: false,
    ),
    QuizQuestion(
      question: 'CI/CD giúp tự động hóa build, test và deploy.',
      answer: true,
    ),
    QuizQuestion(
      question:
          'Trong kiến trúc client-server, frontend thường đảm nhiệm phần giao diện.',
      answer: true,
    ),
    QuizQuestion(
      question:
          'Responsive UI là thiết kế giao diện thích ứng với nhiều kích thước màn hình.',
      answer: true,
    ),
  ];

  int _currentQuestionIndex = 0;
  final List<Icon> _scoreKeeper = [];

  void _handleAnswer(bool userAnswer) {
    final bool isCorrect =
        _questions[_currentQuestionIndex].answer == userAnswer;

    setState(() {
      _scoreKeeper.add(
        Icon(
          isCorrect ? Icons.check : Icons.close,
          color: isCorrect ? Colors.green : Colors.red,
        ),
      );

      if (_currentQuestionIndex < _questions.length - 1) {
        _currentQuestionIndex++;
      } else {
        _showFinishDialog();
      }
    });
  }

  void _resetQuiz() {
    setState(() {
      _currentQuestionIndex = 0;
      _scoreKeeper.clear();
    });
  }

  void _showFinishDialog() {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Hoàn thành'),
          content: const Text('Bạn đã trả lời xong 10 câu hỏi.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _resetQuiz();
              },
              child: const Text('Làm lại'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quizzler - Đúng / Sai')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 5,
              child: Center(
                child: Text(
                  _questions[_currentQuestionIndex].question,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                onPressed: () => _handleAnswer(true),
                child: const Text(
                  'True',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () => _handleAnswer(false),
                child: const Text(
                  'False',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(spacing: 8, children: _scoreKeeper),
          ],
        ),
      ),
    );
  }
}
