import 'package:flutter/material.dart';
import '../models/topic_model.dart';
import '../services/storage_service.dart';

class QuizScreen extends StatefulWidget {
  final Topic topic;
  final VoidCallback onCompleted;

  const QuizScreen({
    super.key,
    required this.topic,
    required this.onCompleted,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final StorageService _storageService = StorageService();
  int currentQuestionIndex = 0;
  int score = 0;
  bool _finishing = false;

  void _answerQuestion(int selectedIndex) async {
    if (_finishing) return;
    if (selectedIndex == widget.topic.questions[currentQuestionIndex].correctIndex) {
      score++;
    }

    if (currentQuestionIndex + 1 < widget.topic.questions.length) {
      setState(() {
        currentQuestionIndex++;
      });
    } else {
      _finishing = true;
      final passed = score == widget.topic.questions.length;

      if (passed) {
        try {
          await _storageService.saveCompletedTopic(widget.topic.id);
        } catch (_) {
          if (!mounted) return;
          _finishing = false;
          score--;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Natija saqlanmadi. Qayta urinib ko‘ring.')),
          );
          return;
        }
        if (!mounted) return;
        widget.onCompleted();
      }

      if (!mounted) return;
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: Text(passed ? 'Tabriklaymiz!' : 'Muvaffaqiyatsiz!'),
          content: Text(
            'Siz ${widget.topic.questions.length} tadan $score ta tog\'ri topdingiz.'
                '${passed ? '\nKeyingi mavzu ochildi!' : '\nQayta urinib ko\'ring.'}',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.topic.questions[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(title: Text(widget.topic.title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Savol ${currentQuestionIndex + 1}/${widget.topic.questions.length}',
              style: const TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 12),
            Text(
              question.text,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            ...List.generate(question.options.length, (index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                    alignment: Alignment.centerLeft,
                  ),
                  onPressed: () => _answerQuestion(index),
                  child: Text(
                    question.options[index],
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}