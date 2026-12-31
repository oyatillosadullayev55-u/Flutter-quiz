import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/question_bank.dart';

// ---- state/app_state.dart ----
/// Butun ilova holati. Telefon xotirasida saqlanadi.
class AppState extends ChangeNotifier {
  AppState._();
  static final AppState instance = AppState._();
  static const _key = 'quiz_state_v1';

  // Sozlamalar
  String userName = 'Alexa';
  String difficulty = 'Easy';
  int dailyGoal = 20;
  int scoreGoal = 80;
  bool premium = false;
  int rating = 0;

  // Statistika
  int totalSeconds = 0;
  int correct = 0;
  int missed = 0;
  int currentStreak = 0;
  int longestStreak = 0;
  int quizzesCompleted = 0;
  int consecutiveDays = 0;
  String lastActiveDate = '';
  String todayDate = '';
  int todayAnswered = 0;
  final Map<String, int> quizProgress = {};

  // ---- Hisoblangan qiymatlar ----
  int get answered => correct + missed;
  double get averageScore => answered == 0 ? 0 : correct / answered;

  int get timePerQuestion {
    switch (difficulty) {
      case 'Hard':
        return 10;
      case 'Medium':
        return 20;
      default:
        return 30;
    }
  }

  int get todayCount =>
      todayDate == _dateKey(DateTime.now()) ? todayAnswered : 0;

  int get streakDays {
    final now = DateTime.now();
    final today = _dateKey(now);
    final yesterday = _dateKey(DateTime(now.year, now.month, now.day - 1));
    return (lastActiveDate == today || lastActiveDate == yesterday)
        ? consecutiveDays
        : 0;
  }

  String get totalTimeText {
    final h = totalSeconds ~/ 3600;
    final m = (totalSeconds % 3600) ~/ 60;
    final s = totalSeconds % 60;
    final mm = m.toString().padLeft(2, '0');
    final ss = s.toString().padLeft(2, '0');
    return h > 0 ? '$h:$mm:$ss' : '$mm:$ss';
  }

  int progressOf(String quizId) => quizProgress[quizId] ?? 0;

  static String _dateKey(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  // ---- Amallar ----
  void registerAnswer(bool isCorrect) {
    final now = DateTime.now();
    final today = _dateKey(now);
    if (todayDate != today) {
      todayDate = today;
      todayAnswered = 0;
    }
    todayAnswered++;

    if (lastActiveDate != today) {
      final yesterday = _dateKey(DateTime(now.year, now.month, now.day - 1));
      consecutiveDays = lastActiveDate == yesterday ? consecutiveDays + 1 : 1;
      lastActiveDate = today;
    }

    if (isCorrect) {
      correct++;
      currentStreak++;
      if (currentStreak > longestStreak) longestStreak = currentStreak;
    } else {
      missed++;
      currentStreak = 0;
    }
    commit();
  }

  /// Bildirishnomasiz (har soniyada chaqiriladi).
  void addSeconds(int s) => totalSeconds += s;

  void setProgress(String quizId, int answeredCount) {
    quizProgress[quizId] = answeredCount;
  }

  void resetQuiz(String quizId) {
    quizProgress[quizId] = 0;
    commit();
  }

  void completeQuiz() {
    quizzesCompleted++;
    commit();
  }

  void setDifficulty(String v) {
    difficulty = v;
    commit();
  }

  void setDailyGoal(int v) {
    dailyGoal = v;
    commit();
  }

  void setScoreGoal(int v) {
    scoreGoal = v;
    commit();
  }

  void setPremium(bool v) {
    premium = v;
    commit();
  }

  void setRating(int v) {
    rating = v;
    commit();
  }

  void setName(String v) {
    userName = v;
    commit();
  }

  void resetProgress() {
    totalSeconds = 0;
    correct = 0;
    missed = 0;
    currentStreak = 0;
    longestStreak = 0;
    quizzesCompleted = 0;
    consecutiveDays = 0;
    lastActiveDate = '';
    todayDate = '';
    todayAnswered = 0;
    quizProgress.clear();
    commit();
  }

  void commit() {
    notifyListeners();
    save();
  }

  // ---- Saqlash / yuklash ----
  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _key,
      jsonEncode({
        'userName': userName,
        'difficulty': difficulty,
        'dailyGoal': dailyGoal,
        'scoreGoal': scoreGoal,
        'premium': premium,
        'rating': rating,
        'totalSeconds': totalSeconds,
        'correct': correct,
        'missed': missed,
        'currentStreak': currentStreak,
        'longestStreak': longestStreak,
        'quizzesCompleted': quizzesCompleted,
        'consecutiveDays': consecutiveDays,
        'lastActiveDate': lastActiveDate,
        'todayDate': todayDate,
        'todayAnswered': todayAnswered,
        'quizProgress': quizProgress,
      }),
    );
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.get(_key);
    if (raw is! String) return;
    try {
      final data = jsonDecode(raw);
      if (data is! Map<String, dynamic>) return;
      int count(String key) {
        final value = data[key];
        return value is int && value >= 0 ? value : 0;
      }

      String text(String key, [String fallback = '']) {
        final value = data[key];
        return value is String ? value : fallback;
      }

      userName = text('userName', userName);
      final level = text('difficulty');
      difficulty = const ['Easy', 'Medium', 'Hard'].contains(level) ? level : 'Easy';
      final daily = count('dailyGoal');
      dailyGoal = const [10, 20, 30, 50].contains(daily) ? daily : 20;
      final goal = count('scoreGoal');
      scoreGoal = const [60, 70, 80, 90].contains(goal) ? goal : 80;
      premium = data['premium'] == true;
      rating = count('rating').clamp(0, 5).toInt();
      totalSeconds = count('totalSeconds');
      correct = count('correct');
      missed = count('missed');
      currentStreak = count('currentStreak');
      longestStreak = count('longestStreak');
      quizzesCompleted = count('quizzesCompleted');
      consecutiveDays = count('consecutiveDays');
      lastActiveDate = text('lastActiveDate');
      todayDate = text('todayDate');
      todayAnswered = count('todayAnswered');
      quizProgress.clear();
      final progress = data['quizProgress'];
      if (progress is Map<String, dynamic>) {
        for (final topic in allTopics) {
          final value = progress[topic.id];
          if (value is int && value > 0) {
            quizProgress[topic.id] = value.clamp(0, topic.questions.length).toInt();
          }
        }
      }
    } on FormatException {
      // Retain defaults when an interrupted write left incomplete JSON.
    }
  }
}
