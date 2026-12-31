import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'data/question_bank.dart';
import 'state/app_state.dart';

export 'data/question_bank.dart';
export 'state/app_state.dart';

// ---- core/app_colors.dart ----
class AppColors {
  AppColors._();

  static const background = Color(0xFFCBD6F7);
  static const header = Color(0xFF86AAF6);
  static const primary = Color(0xFF5B8DEF);
  static const textDark = Color(0xFF1E2A4A);
  static const textLight = Color(0xFF7A86A8);
  static const white = Colors.white;

  static const pink = Color(0xFFFFC9D2);
  static const pinkDark = Color(0xFFFF5A74);
  static const mint = Color(0xFFC8F5EA);
  static const mintDark = Color(0xFF2EC4A0);
  static const yellow = Color(0xFFFFEBB5);
  static const yellowDark = Color(0xFFFFB400);
  static const lavender = Color(0xFFC3CBF7);
  static const indigo = Color(0xFF5560E8);

  static const quizRed = [Color(0xFFFF8A8A), Color(0xFFFF5A74)];
  static const quizGreen = [Color(0xFF6EE7B7), Color(0xFF22B8A0)];
  static const quizBlue = [Color(0xFF8DB4FF), Color(0xFF6A94F2)];
  static const premium = [Color(0xFF5FE3B0), Color(0xFF1FC4A8)];
}

// ---- models/quiz.dart ----
class Quiz {
  final String id;
  final int number;
  final String title;
  final String category;
  final List<Color> colors;
  final IconData icon;
  final bool premium;

  const Quiz({
    required this.id,
    required this.number,
    required this.title,
    required this.category,
    required this.colors,
    required this.icon,
    this.premium = false,
  });
}

// ---- data/quizzes.dart ----
const List<List<Color>> _palettes = [
  AppColors.quizBlue,
  AppColors.quizGreen,
  AppColors.quizRed,
];

const List<IconData> _icons = [
  Icons.menu_book_rounded,
  Icons.code_rounded,
  Icons.widgets_rounded,
  Icons.layers_rounded,
  Icons.phone_android_rounded,
];

/// Har bir mavzu uchun bitta test.
final List<Quiz> allQuizzes = [
  for (final t in allTopics)
    Quiz(
      id: t.id,
      number: t.number,
      title: t.title,
      category: t.id,
      colors: _palettes[t.number % _palettes.length],
      icon: _icons[t.number % _icons.length],
    ),
];

// ---- widgets/wavy_header.dart ----
/// Yumaloq pastki burchakli ko'k sarlavha.
class WavyHeader extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;

  const WavyHeader({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(20, 20, 20, 24),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF9DBBFA), AppColors.header],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: child,
    );
  }
}

// ---- widgets/round_back_button.dart ----
class RoundBackButton extends StatelessWidget {
  final VoidCallback? onTap;

  const RoundBackButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.arrow_back, size: 18),
      ),
    );
  }
}

// ---- widgets/section_header.dart ----
class SectionHeader extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onActionTap;

  const SectionHeader({
    super.key,
    required this.title,
    this.action,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),
        if (action != null)
          GestureDetector(
            onTap: onActionTap,
            child: Text(
              action!,
              style: const TextStyle(fontSize: 11, color: AppColors.textLight),
            ),
          ),
      ],
    );
  }
}

// ---- widgets/average_score_card.dart ----
class AverageScoreCard extends StatelessWidget {
  final double percent; // 0..1
  final int goal;

  const AverageScoreCard({
    super.key,
    required this.percent,
    required this.goal,
  });

  @override
  Widget build(BuildContext context) {
    final pct = (percent * 100).round();
    final reached = pct >= goal && percent > 0;
    final ringColor = reached ? AppColors.mintDark : AppColors.primary;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFDCE6FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.assignment_outlined,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Average score',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
                Text(
                  'Goal $goal%',
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textLight,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 44,
            height: 44,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 44,
                  height: 44,
                  child: CircularProgressIndicator(
                    value: percent,
                    strokeWidth: 5,
                    backgroundColor: const Color(0xFFDCE6FF),
                    color: ringColor,
                  ),
                ),
                Text(
                  '$pct%',
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---- widgets/mini_stat_card.dart ----
class MiniStatCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String label;
  final String value;
  final Color valueColor;
  final VoidCallback? onTap;

  const MiniStatCard({
    super.key,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.label,
    required this.value,
    required this.valueColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: iconColor),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: valueColor,
                ),
              ),
              GestureDetector(
                onTap: onTap,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: const BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_forward,
                    size: 14,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---- widgets/total_progress.dart ----
/// Home va Stats ekranlarida umumiy ishlatiladi.
class TotalProgress extends StatelessWidget {
  final VoidCallback? onSeeAll;

  const TotalProgress({super.key, this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    final s = AppState.instance;
    return ListenableBuilder(
      listenable: s,
      builder: (context, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              title: 'Total progress',
              action: onSeeAll == null ? null : 'see all',
              onActionTap: onSeeAll,
            ),
            const SizedBox(height: 10),
            AverageScoreCard(percent: s.averageScore, goal: s.scoreGoal),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: MiniStatCard(
                    icon: Icons.local_fire_department_outlined,
                    iconBg: AppColors.pink,
                    iconColor: AppColors.pinkDark,
                    label: 'consecutive\ndays',
                    value: '${s.streakDays}',
                    valueColor: AppColors.pinkDark,
                    onTap: onSeeAll,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: MiniStatCard(
                    icon: Icons.check_circle_outline,
                    iconBg: AppColors.mint,
                    iconColor: AppColors.mintDark,
                    label: 'Quiz\ncompleted',
                    value: '${s.quizzesCompleted}',
                    valueColor: AppColors.mintDark,
                    onTap: onSeeAll,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

// ---- widgets/quiz_card.dart ----
class QuizCard extends StatelessWidget {
  final Quiz quiz;
  final int total;
  final String status;
  final String buttonLabel;
  final bool locked;
  final VoidCallback onTap;

  const QuizCard({
    super.key,
    required this.quiz,
    required this.total,
    required this.status,
    required this.buttonLabel,
    required this.locked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: quiz.colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Icon(quiz.icon, size: 38, color: Colors.white),
              if (locked)
                const Positioned(
                  right: 0,
                  top: 0,
                  child: Icon(
                    Icons.lock_rounded,
                    size: 18,
                    color: Colors.white,
                  ),
                ),
            ],
          ),
          Column(
            children: [
              Text(
                '${quiz.number}-mavzu',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                quiz.title,
                maxLines: 2,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '$total savol · $status',
                style: const TextStyle(color: Colors.white70, fontSize: 9),
              ),
              const SizedBox(height: 6),
              GestureDetector(
                onTap: onTap,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    buttonLabel,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---- widgets/setting_tile.dart ----
class SettingTile extends StatelessWidget {
  final String title;
  final String? value;
  final IconData? leadingIcon;
  final Color? background;
  final Color? iconColor;
  final String? subtitle;
  final IconData trailingIcon;
  final VoidCallback? onTap;

  const SettingTile({
    super.key,
    required this.title,
    this.value,
    this.leadingIcon,
    this.background,
    this.iconColor,
    this.subtitle,
    this.trailingIcon = Icons.chevron_right,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: background ?? Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            if (leadingIcon != null) ...[
              Icon(leadingIcon, color: iconColor ?? AppColors.primary),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.textLight,
                      ),
                    ),
                ],
              ),
            ),
            if (value != null)
              Padding(
                padding: const EdgeInsets.only(right: 4),
                child: Text(
                  value!,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textDark,
                  ),
                ),
              ),
            Icon(trailingIcon, size: 18, color: AppColors.textDark),
          ],
        ),
      ),
    );
  }
}

// ---- widgets/custom_bottom_nav.dart ----
class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const _items = [
    (Icons.home_rounded, 'Home'),
    (Icons.bar_chart_rounded, 'Stats'),
    (Icons.settings_outlined, 'Settings'),
    (Icons.person_outline, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: List.generate(_items.length, (i) {
            final selected = i == currentIndex;
            final color = selected ? AppColors.primary : AppColors.textDark;
            return Expanded(
              child: InkWell(
                onTap: () => onTap(i),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      height: 3,
                      width: 36,
                      decoration: BoxDecoration(
                        color: selected
                            ? AppColors.primary
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Icon(_items[i].$1, size: 22, color: color),
                    const SizedBox(height: 2),
                    Text(
                      _items[i].$2,
                      style: TextStyle(fontSize: 10, color: color),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

// ---- widgets/premium_sheet.dart ----
/// Premium oynasi. Hozircha DEMO: haqiqiy to'lov ulanmagan.
Future<void> showPremiumSheet(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (ctx) {
      final s = AppState.instance;
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(colors: AppColors.premium),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.workspace_premium_rounded,
                  color: Colors.white,
                  size: 34,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                s.premium ? 'Premium faol' : 'GO premium',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Barcha savollar to\'plamini oching (Dasturlash testi va boshqalar).',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textLight),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.mintDark,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    s.setPremium(!s.premium);
                    Navigator.pop(ctx);
                  },
                  child: Text(
                    s.premium
                        ? 'Premiumni o\'chirish (demo)'
                        : 'Faollashtirish (demo)',
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

// ---- screens/result_screen.dart ----
class ResultScreen extends StatelessWidget {
  final String title;
  final int correct;
  final int total;
  final void Function(BuildContext) onRetry;

  const ResultScreen({
    super.key,
    required this.title,
    required this.correct,
    required this.total,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final percent = total == 0 ? 0 : (correct / total * 100).round();
    final goal = AppState.instance.scoreGoal;
    final reached = percent >= goal;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            WavyHeader(
              padding: const EdgeInsets.fromLTRB(20, 32, 20, 32),
              child: Column(
                children: [
                  Icon(
                    reached ? Icons.emoji_events_rounded : Icons.flag_rounded,
                    size: 64,
                    color: const Color(0xFFFFD36B),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$percent%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 44,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    '$correct / $total to\'g\'ri',
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: reached ? AppColors.mint : AppColors.yellow,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Icon(
                      reached
                          ? Icons.check_circle_rounded
                          : Icons.info_outline_rounded,
                      color: reached
                          ? AppColors.mintDark
                          : AppColors.yellowDark,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        reached
                            ? 'Ajoyib! $goal% maqsadingizga erishdingiz.'
                            : 'Maqsad $goal%. Yana urinib ko\'ring!',
                        style: const TextStyle(color: AppColors.textDark),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () => onRetry(context),
                      child: const Text('Qayta boshlash'),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Bosh sahifa'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---- screens/quiz_screen.dart ----
class QuizScreen extends StatefulWidget {
  final String title;
  final List<Question> questions;
  final String? quizId;
  final int startIndex;

  const QuizScreen({
    super.key,
    required this.title,
    required this.questions,
    this.quizId,
    this.startIndex = 0,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final AppState _state = AppState.instance;
  late int _index;
  int _selected = -1;
  bool _answered = false;
  int _remaining = 0;
  int _sessionCorrect = 0;
  Timer? _timer;
  bool _finished = false;

  Question get _question => widget.questions[_index];

  @override
  void initState() {
    super.initState();
    _index = widget.startIndex;
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _remaining = _state.timePerQuestion;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _state.addSeconds(1);
      if (_remaining <= 1) {
        setState(() => _remaining = 0);
        _answer(-1); // vaqt tugadi
      } else {
        setState(() => _remaining--);
      }
    });
  }

  void _answer(int choice) {
    if (_answered) return;
    _timer?.cancel();
    final isCorrect = choice == _question.correct;
    setState(() {
      _selected = choice;
      _answered = true;
      if (isCorrect) _sessionCorrect++;
    });
    if (widget.quizId != null) {
      _state.setProgress(widget.quizId!, _index + 1);
    }
    _state.registerAnswer(isCorrect);
  }

  void _next() {
    if (!_answered || _finished) return;
    if (_index + 1 >= widget.questions.length) {
      _finished = true;
      // The result route outlives this State. Capture only immutable inputs.
      final quiz = widget;
      final correct = _sessionCorrect;
      _state.completeQuiz();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            title: quiz.title,
            correct: correct,
            total: quiz.questions.length - quiz.startIndex,
            onRetry: (ctx) => _retry(ctx, quiz),
          ),
        ),
      );
      return;
    }
    setState(() {
      _index++;
      _selected = -1;
      _answered = false;
    });
    _startTimer();
  }

  static void _retry(BuildContext ctx, QuizScreen quiz) {
    if (quiz.quizId != null) AppState.instance.resetQuiz(quiz.quizId!);
    Navigator.pushReplacement(
      ctx,
      MaterialPageRoute(
        builder: (_) => QuizScreen(
          title: quiz.title,
          questions: quiz.questions,
          quizId: quiz.quizId,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    Future.microtask(_state.commit); // vaqt va progressni saqlash
    super.dispose();
  }

  Color _optionColor(int i) {
    if (!_answered) return Colors.white;
    if (i == _question.correct) return AppColors.mint;
    if (i == _selected) return AppColors.pink;
    return Colors.white;
  }

  Color _optionBorder(int i) {
    if (!_answered) return Colors.transparent;
    if (i == _question.correct) return AppColors.mintDark;
    if (i == _selected) return AppColors.pinkDark;
    return Colors.transparent;
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.questions.length;
    final lowTime = _remaining <= 5;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            WavyHeader(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      RoundBackButton(onTap: () => Navigator.pop(context)),
                      Expanded(
                        child: Text(
                          widget.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      Container(
                        width: 36,
                        height: 36,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: lowTime ? AppColors.pinkDark : Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '$_remaining',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: lowTime ? Colors.white : AppColors.textDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Question ${_index + 1}/$total',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        '${_state.difficulty}',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: (_index + (_answered ? 1 : 0)) / total,
                      minHeight: 8,
                      backgroundColor: Colors.white24,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(
                      _question.text,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  for (int i = 0; i < _question.options.length; i++)
                    GestureDetector(
                      onTap: () => _answer(i),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: _optionColor(i),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: _optionBorder(i), width: 2),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 12,
                              backgroundColor: const Color(0xFFDCE6FF),
                              child: Text(
                                String.fromCharCode(65 + i),
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                _question.options[i],
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: AppColors.textDark,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: _answered ? _next : null,
                  child: Text(_index + 1 >= total ? 'Finish' : 'Next'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---- screens/quiz_launcher.dart ----
void startDailyQuiz(BuildContext context) {
  final s = AppState.instance;
  final all = List<Question>.of(QuestionBank.all)..shuffle();
  if (all.isEmpty) return;
  final count = s.dailyGoal.clamp(1, all.length).toInt();
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) =>
          QuizScreen(title: 'Daily quiz', questions: all.take(count).toList()),
    ),
  );
}

void startTopicQuiz(BuildContext context, Quiz quiz) {
  final s = AppState.instance;
  if (quiz.premium && !s.premium) {
    showPremiumSheet(context);
    return;
  }
  final questions = QuestionBank.byCategory(quiz.category);
  var start = s.progressOf(quiz.id);
  if (questions.isEmpty) return;
  if (start < 0 || start >= questions.length) {
    start = 0;
    s.resetQuiz(quiz.id);
  }
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => QuizScreen(
        title: '${quiz.number}. ${quiz.title}',
        questions: questions,
        quizId: quiz.id,
        startIndex: start,
      ),
    ),
  );
}

// ---- screens/topics_screen.dart ----
/// Barcha mavzular ro'yxati.
class TopicsScreen extends StatelessWidget {
  const TopicsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = AppState.instance;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            WavyHeader(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: Row(
                children: [
                  RoundBackButton(onTap: () => Navigator.pop(context)),
                  const Expanded(
                    child: Text(
                      'ALL TOPICS',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 36),
                ],
              ),
            ),
            Expanded(
              child: ListenableBuilder(
                listenable: s,
                builder: (context, _) {
                  return ListView.separated(
                    padding: const EdgeInsets.all(20),
                    itemCount: allQuizzes.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, i) {
                      final quiz = allQuizzes[i];
                      final total = QuestionBank.byCategory(quiz.category)
                          .length;
                      final p = s.progressOf(quiz.id);
                      final done = p >= total;
                      final label = p == 0
                          ? 'start'
                          : (done ? 'restart' : 'continue');
                      return GestureDetector(
                        onTap: () => startTopicQuiz(context, quiz),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(colors: quiz.colors),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  '${quiz.number}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      quiz.title,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.textDark,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '$total savol · ${done ? "tugatilgan" : "$p ta javob berilgan"}',
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: AppColors.textLight,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(6),
                                      child: LinearProgressIndicator(
                                        value: total == 0 ? 0 : p / total,
                                        minHeight: 5,
                                        backgroundColor: const Color(
                                          0xFFDCE6FF,
                                        ),
                                        color: done
                                            ? AppColors.mintDark
                                            : AppColors.primary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  label,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---- screens/home_screen.dart ----
class HomeScreen extends StatelessWidget {
  final ValueChanged<int> onNavigate;

  const HomeScreen({super.key, required this.onNavigate});

  String _greeting() {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good morning';
    if (h < 18) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final s = AppState.instance;
    return ListenableBuilder(
      listenable: s,
      builder: (context, _) {
        final dailyCount = min(s.dailyGoal, QuestionBank.all.length);
        return SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WavyHeader(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _greeting(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                ),
                              ),
                              Text(
                                '${s.userName} !',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          GestureDetector(
                            onTap: () => onNavigate(3),
                            child: CircleAvatar(
                              radius: 20,
                              backgroundColor: Colors.white,
                              child: Text(
                                s.userName.isEmpty
                                    ? '?'
                                    : s.userName[0].toUpperCase(),
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _DailyQuizCard(
                        count: dailyCount,
                        today: s.todayCount,
                        goal: s.dailyGoal,
                        onTap: () => startDailyQuiz(context),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: SectionHeader(
                    title: 'Your quizzes',
                    action: 'see all',
                    onActionTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const TopicsScreen()),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 190,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    scrollDirection: Axis.horizontal,
                    itemCount: allQuizzes.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (_, i) {
                      final quiz = allQuizzes[i];
                      final total = QuestionBank.byCategory(quiz.category)
                          .length;
                      final p = s.progressOf(quiz.id);
                      final locked = quiz.premium && !s.premium;
                      String status;
                      String button;
                      if (locked) {
                        status = 'premium';
                        button = 'unlock';
                      } else if (p == 0) {
                        status = 'not started';
                        button = 'start';
                      } else if (p >= total) {
                        status = 'completed';
                        button = 'restart';
                      } else {
                        status = '$p completed';
                        button = 'continue';
                      }
                      return QuizCard(
                        quiz: quiz,
                        total: total,
                        status: status,
                        buttonLabel: button,
                        locked: locked,
                        onTap: () => startTopicQuiz(context, quiz),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                  child: TotalProgress(onSeeAll: () => onNavigate(1)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DailyQuizCard extends StatelessWidget {
  final int count;
  final int today;
  final int goal;
  final VoidCallback onTap;

  const _DailyQuizCard({
    required this.count,
    required this.today,
    required this.goal,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFFF8E9E), Color(0xFFFF5A74)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            Container(
              width: 70,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.25),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.quiz_rounded,
                size: 44,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Daily quiz',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$count questions',
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  Text(
                    'Today: $today/$goal',
                    style: const TextStyle(color: Colors.white70, fontSize: 11),
                  ),
                ],
              ),
            ),
            Container(
              width: 38,
              height: 38,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_forward, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}

// ---- screens/stats_screen.dart ----
class StatsScreen extends StatelessWidget {
  final VoidCallback onBack;

  const StatsScreen({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final s = AppState.instance;
    return ListenableBuilder(
      listenable: s,
      builder: (context, _) {
        return SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            child: Column(
              children: [
                WavyHeader(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: RoundBackButton(onTap: onBack),
                      ),
                      const Icon(
                        Icons.pie_chart_rounded,
                        size: 64,
                        color: Color(0xFFFFB86B),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'YOUR STATS',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Text(
                        'all time stats',
                        style: TextStyle(color: Colors.white70, fontSize: 11),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                _StatTile(
                                  icon: Icons.timer_outlined,
                                  label: 'Total time',
                                  value: s.totalTimeText,
                                  bg: AppColors.mint,
                                  color: AppColors.mintDark,
                                  height: 120,
                                ),
                                const SizedBox(height: 10),
                                _StatTile(
                                  icon: Icons.close_rounded,
                                  label: 'Missed questions',
                                  value: '${s.missed}',
                                  bg: AppColors.yellow,
                                  color: AppColors.yellowDark,
                                  height: 120,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 24),
                              child: Column(
                                children: [
                                  _StatTile(
                                    icon: Icons.show_chart_rounded,
                                    label: 'Longest streak',
                                    value: '${s.longestStreak}',
                                    bg: AppColors.pink,
                                    color: AppColors.pinkDark,
                                    height: 100,
                                  ),
                                  const SizedBox(height: 10),
                                  _StatTile(
                                    icon: Icons.check_circle_rounded,
                                    label: 'Correct answers',
                                    value: '${s.correct}',
                                    bg: AppColors.lavender,
                                    color: AppColors.indigo,
                                    height: 130,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.fromLTRB(20, 16, 20, 20),
                  child: TotalProgress(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _StatTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color bg;
  final Color color;
  final double height;

  const _StatTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.bg,
    required this.color,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            child: Icon(icon, size: 18, color: Colors.white),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, color: AppColors.textDark),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

// ---- screens/settings_screen.dart ----
class SettingsScreen extends StatelessWidget {
  final VoidCallback onBack;

  const SettingsScreen({super.key, required this.onBack});

  static const _shareText =
      'Quiz App - bilimingizni sinab ko\'ring! https://play.google.com/store/apps/details?id=com.example.quiz_app';

  Future<void> _pick<T>(
    BuildContext context, {
    required String title,
    required List<T> values,
    required T current,
    required String Function(T) label,
    String Function(T)? hint,
    required ValueChanged<T> onSelected,
  }) async {
    final result = await showModalBottomSheet<T>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            for (final v in values)
              ListTile(
                title: Text(label(v)),
                subtitle: hint == null ? null : Text(hint(v)),
                trailing: v == current
                    ? const Icon(Icons.check, color: AppColors.primary)
                    : null,
                onTap: () => Navigator.pop(ctx, v),
              ),
          ],
        ),
      ),
    );
    if (result != null) onSelected(result);
  }

  Future<void> _rate(BuildContext context) async {
    final s = AppState.instance;
    int stars = s.rating;
    final result = await showDialog<int>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Rate us'),
          content: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (int i = 1; i <= 5; i++)
                IconButton(
                  onPressed: () => setLocal(() => stars = i),
                  icon: Icon(
                    i <= stars ? Icons.star_rounded : Icons.star_border_rounded,
                    color: AppColors.yellowDark,
                    size: 32,
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Bekor qilish'),
            ),
            TextButton(
              onPressed: stars == 0 ? null : () => Navigator.pop(ctx, stars),
              child: const Text('Yuborish'),
            ),
          ],
        ),
      ),
    );
    if (result != null) {
      s.setRating(result);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Rahmat! Bahoyingiz: $result/5')),
        );
      }
    }
  }

  Future<void> _share(BuildContext context) async {
    await Clipboard.setData(const ClipboardData(text: _shareText));
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Havola nusxalandi')));
    }
  }

  Future<void> _confirmReset(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset progress'),
        content: const Text("Barcha natijalar o'chiriladi. Davom etasizmi?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Bekor qilish'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Ha'),
          ),
        ],
      ),
    );
    if (ok == true) {
      AppState.instance.resetProgress();
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('Progress tozalandi')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = AppState.instance;
    return ListenableBuilder(
      listenable: s,
      builder: (context, _) {
        return SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WavyHeader(
                  child: Column(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: RoundBackButton(onTap: onBack),
                          ),
                          const Text(
                            'SETTINGS',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      GestureDetector(
                        onTap: () => showPremiumSheet(context),
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: AppColors.premium,
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      s.premium
                                          ? 'all questions unlocked'
                                          : 'unlock all questions',
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 11,
                                      ),
                                    ),
                                    Text(
                                      s.premium
                                          ? 'Premium active'
                                          : 'GO premium',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                width: 38,
                                height: 38,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.arrow_forward,
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _Label('Study setting'),
                      SettingTile(
                        title: 'Difficulty',
                        value: s.difficulty,
                        onTap: () => _pick<String>(
                          context,
                          title: 'Difficulty',
                          values: const ['Easy', 'Medium', 'Hard'],
                          current: s.difficulty,
                          label: (v) => v,
                          hint: (v) => v == 'Easy'
                              ? 'Har savolga 30 soniya'
                              : v == 'Medium'
                              ? 'Har savolga 20 soniya'
                              : 'Har savolga 10 soniya',
                          onSelected: s.setDifficulty,
                        ),
                      ),
                      SettingTile(
                        title: 'Daily Goal',
                        value: '${s.dailyGoal} qus',
                        onTap: () => _pick<int>(
                          context,
                          title: 'Daily Goal',
                          values: const [10, 20, 30, 50],
                          current: s.dailyGoal,
                          label: (v) => '$v qus',
                          onSelected: s.setDailyGoal,
                        ),
                      ),
                      SettingTile(
                        title: 'Score Goal',
                        value: '${s.scoreGoal}%',
                        onTap: () => _pick<int>(
                          context,
                          title: 'Score Goal',
                          values: const [60, 70, 80, 90],
                          current: s.scoreGoal,
                          label: (v) => '$v%',
                          onSelected: s.setScoreGoal,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const _Label('community'),
                      SettingTile(
                        title: 'Rate us',
                        subtitle: s.rating == 0
                            ? 'your rating help us to improve!'
                            : 'Sizning bahoyingiz: ${s.rating}/5',
                        leadingIcon: Icons.star_rounded,
                        iconColor: AppColors.yellowDark,
                        background: AppColors.yellow,
                        onTap: () => _rate(context),
                      ),
                      SettingTile(
                        title: 'Share',
                        subtitle: 'Link to app store',
                        leadingIcon: Icons.send_rounded,
                        iconColor: AppColors.indigo,
                        background: AppColors.lavender,
                        onTap: () => _share(context),
                      ),
                      const SizedBox(height: 8),
                      const _Label('Exam'),
                      SettingTile(
                        title: 'Reset progress',
                        trailingIcon: Icons.refresh,
                        onTap: () => _confirmReset(context),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: AppColors.textDark,
        ),
      ),
    );
  }
}

// ---- screens/profile_screen.dart ----
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _editName(BuildContext context) async {
    final s = AppState.instance;
    final controller = TextEditingController(text: s.userName);
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Ismni o\'zgartirish'),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: 20,
          decoration: const InputDecoration(hintText: 'Ismingiz'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Bekor qilish'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: const Text('Saqlash'),
          ),
        ],
      ),
    );
    if (result != null && result.isNotEmpty) s.setName(result);
  }

  @override
  Widget build(BuildContext context) {
    final s = AppState.instance;
    return ListenableBuilder(
      listenable: s,
      builder: (context, _) {
        final accuracy = (s.averageScore * 100).round();
        return SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            child: Column(
              children: [
                WavyHeader(
                  padding: const EdgeInsets.fromLTRB(20, 32, 20, 32),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 44,
                        backgroundColor: Colors.white,
                        child: Text(
                          s.userName.isEmpty
                              ? '?'
                              : s.userName[0].toUpperCase(),
                          style: const TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            s.userName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: () => _editName(context),
                            child: const Icon(
                              Icons.edit_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        s.premium ? 'Premium' : 'Free plan',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      _InfoRow(
                        Icons.quiz_rounded,
                        'Javob berilgan savollar',
                        '${s.answered}',
                      ),
                      _InfoRow(
                        Icons.check_circle_rounded,
                        "To'g'ri javoblar",
                        '${s.correct}',
                      ),
                      _InfoRow(Icons.percent_rounded, 'Aniqlik', '$accuracy%'),
                      _InfoRow(
                        Icons.emoji_events_rounded,
                        'Tugatilgan testlar',
                        '${s.quizzesCompleted}',
                      ),
                      _InfoRow(
                        Icons.local_fire_department_rounded,
                        'Ketma-ket kunlar',
                        '${s.streakDays}',
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () => showPremiumSheet(context),
                          icon: const Icon(Icons.workspace_premium_rounded),
                          label: Text(
                            s.premium
                                ? 'Premium boshqaruvi'
                                : 'Premiumga o\'tish',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow(this.icon, this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 13, color: AppColors.textDark),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }
}

// ---- screens/main_shell.dart ----
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _go(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onNavigate: _go),
      StatsScreen(onBack: () => _go(0)),
      SettingsScreen(onBack: () => _go(0)),
      const ProfileScreen(),
    ];
    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: CustomBottomNav(currentIndex: _index, onTap: _go),
    );
  }
}

// ---- main.dart ----
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppState.instance.load();
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        fontFamily: 'Roboto',
      ),
      home: const MainShell(),
    );
  }
}
