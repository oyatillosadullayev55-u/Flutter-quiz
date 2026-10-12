import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _keyCompletedTopics = 'completed_topics';

  Future<Set<String>> getCompletedTopics() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_keyCompletedTopics) ?? [];
    return list.toSet();
  }

  Future<void> saveCompletedTopic(String topicId) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_keyCompletedTopics) ?? [];
    if (!list.contains(topicId)) {
      list.add(topicId);
      await prefs.setStringList(_keyCompletedTopics, list);
    }
  }
}