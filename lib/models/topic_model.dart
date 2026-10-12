import 'question_model.dart';

class Topic {
  final String id;
  final String title;
  final List<Question> questions;

  Topic({
    required this.id,
    required this.title,
    required this.questions,
  });
}