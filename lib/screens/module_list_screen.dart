import 'package:flutter/material.dart';
import '../data/quiz_data.dart';
import '../services/storage_service.dart';
import 'topic_list_screen.dart';

class ModuleListScreen extends StatefulWidget {
  const ModuleListScreen({super.key});

  @override
  State<ModuleListScreen> createState() => _ModuleListScreenState();
}

class _ModuleListScreenState extends State<ModuleListScreen> {
  final StorageService _storageService = StorageService();
  Set<String> completedTopics = {};

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final topics = await _storageService.getCompletedTopics();
    setState(() {
      completedTopics = topics;
    });
  }

  bool _isModuleUnlocked(int moduleIndex) {
    if (moduleIndex == 0) return true;
    final previousModule = appModules[moduleIndex - 1];
    return previousModule.topics.every((t) => completedTopics.contains(t.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Quiz Modullari')),
      body: ListView.builder(
        itemCount: appModules.length,
        itemBuilder: (context, index) {
          final module = appModules[index];
          final isUnlocked = _isModuleUnlocked(index);

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: isUnlocked ? Colors.white : Colors.grey.shade200,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: isUnlocked ? Colors.indigo : Colors.grey,
                child: Icon(
                  isUnlocked ? Icons.book : Icons.lock,
                  color: Colors.white,
                ),
              ),
              title: Text(
                module.title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isUnlocked ? Colors.black : Colors.grey,
                ),
              ),
              subtitle: Text(
                isUnlocked ? '${module.topics.length} ta mavzu' : 'Qulflangan',
              ),
              trailing: isUnlocked ? const Icon(Icons.chevron_right) : null,
              onTap: isUnlocked
                  ? () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TopicListScreen(
                      module: module,
                      completedTopics: completedTopics,
                      onProgressUpdate: _loadProgress,
                    ),
                  ),
                );
                _loadProgress();
              }
                  : null,
            ),
          );
        },
      ),
    );
  }
}