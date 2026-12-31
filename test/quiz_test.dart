import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_quiz/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('All topics have distinct keys and valid answer indices', () {
    expect(allTopics.map((t) => t.id).toSet(), hasLength(allTopics.length));
    for (final topic in allTopics) {
      expect(topic.questions, isNotEmpty);
      for (final q in topic.questions) {
        expect(q.options.length, greaterThan(1));
        expect(q.correct, inInclusiveRange(0, q.options.length - 1), reason: q.text);
      }
    }
  });

  test('Corrupted entries do not erase valid scores or break indexing', () async {
    SharedPreferences.setMockInitialValues({
      'quiz_state_v1': jsonEncode({
        'correct': 12, 'missed': 'x', 'dailyGoal': 0,
        'quizProgress': {'t1': -1, 't2': 9999, 'unknown': 7},
      }),
    });
    final state = AppState.instance;
    await state.load();
    expect(state.correct, 12);
    expect(state.missed, 0);
    expect(state.dailyGoal, 20);
    expect(state.progressOf('t1'), 0);
    expect(state.progressOf('t2'), QuestionBank.byCategory('t2').length);
    expect(state.quizProgress.containsKey('unknown'), isFalse);
  });

  testWidgets('Retry works after the old quiz route is disposed', (tester) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(480, 960);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const MaterialApp(
      home: QuizScreen(title: 'Demo', quizId: 't1', questions: [
        Question('2 + 2?', ['4', '3'], 0),
      ]),
    ));
    await tester.tap(find.text('4').last);
    await tester.pump();
    await tester.tap(find.text('Finish'));
    await tester.pumpAndSettle();
    expect(AppState.instance.progressOf('t1'), 1);
    await tester.tap(find.text('Qayta boshlash'));
    await tester.pumpAndSettle();
    expect(find.text('2 + 2?'), findsOneWidget);
    expect(AppState.instance.progressOf('t1'), 0);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });
}
