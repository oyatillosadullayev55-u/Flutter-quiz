import 'package:flutter/material.dart';
import '../models/module_model.dart';
import 'quiz_screen.dart';

class TopicListScreen extends StatelessWidget {
  final QuizModule module;
  final Set<String> completedTopics;
  final VoidCallback onProgressUpdate;

  const TopicListScreen({
    super.key,
    required this.module,
    required this.completedTopics,
    required this.onProgressUpdate,
  });

  bool _isTopicUnlocked(int topicIndex) {
    if (topicIndex == 0) return true;
    final previousTopicId = module.topics[topicIndex - 1].id;
    return completedTopics.contains(previousTopicId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(module.title)),
      body: ListView.builder(
        itemCount: module.topics.length,
        itemBuilder: (context, index) {
          final topic = module.topics[index];
          final isUnlocked = _isTopicUnlocked(index);
          final isCompleted = completedTopics.contains(topic.id);

          return ListTile(
            leading: Icon(
              isCompleted
                  ? Icons.check_circle
                  : (isUnlocked ? Icons.play_circle_fill : Icons.lock),
              color: isCompleted
                  ? Colors.green
                  : (isUnlocked ? Colors.indigo : Colors.grey),
            ),
            title: Text(
              topic.title,
              style: TextStyle(
                color: isUnlocked ? Colors.black : Colors.grey,
                decoration: isCompleted ? TextDecoration.lineThrough : null,
              ),
            ),
            trailing: isUnlocked ? const Icon(Icons.arrow_forward_ios, size: 16) : null,
            onTap: isUnlocked
                ? () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => QuizScreen(
                    topic: topic,
                    onCompleted: onProgressUpdate,
                  ),
                ),
              );
            }
                : null,
          );
        },
      ),
    );
  }
}