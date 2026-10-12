import 'topic_model.dart';

class QuizModule {
  final String id;
  final String title;
  final List<Topic> topics;

  QuizModule({
    required this.id,
    required this.title,
    required this.topics,
  });
}