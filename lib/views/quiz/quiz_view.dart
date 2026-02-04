import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../controllers/quiz_controller.dart';
import '../../models/category_model.dart';
import '../../services/router_service.dart';
import '../../widgets/scaffold_widget.dart';
import '../../widgets/text_widget.dart';

class QuizView extends StatefulWidget {
  const QuizView({super.key, required this.category});

  final CategoryModel category;

  @override
  State<QuizView> createState() => _QuizViewState();
}

class _QuizViewState extends State<QuizView> {
  bool started = false;

  @override
  void initState() {
    super.initState();

    final quiz = context.read<QuizController>();

    Future.microtask(() {
      quiz.start(
        categoryId: widget.category.id,
        categoryTitle: widget.category.title,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final quiz = context.watch<QuizController>();

    if (quiz.loading) {
      return const ScaffoldWidget(
        showAppBar: false,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (quiz.finished) {
      final result = quiz.buildResult();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          context.go(AppRoutes.quizResult, extra: result);
        }
      });

      return const ScaffoldWidget(showAppBar: false, body: SizedBox.shrink());
    }

    final q = quiz.current;
    if (q == null) {
      return const ScaffoldWidget(
        showAppBar: false,
        body: Center(child: TextWidget('No questions found')),
      );
    }

    final progressPercent = (quiz.questionProgress * 100).round();

    return ScaffoldWidget(
      showAppBar: false,
      padding: const EdgeInsets.all(16),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              TextWidget(
                '${quiz.index + 1}/${quiz.total} -> $progressPercent%',
                bodyMedium: true,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: quiz.questionProgress,
                    minHeight: 8,
                    backgroundColor: AppColors.border,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: TextWidget(
              q.question,
              bodyMedium: true,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 14),

          if (quiz.isCorrect != null)
            TextWidget(
              quiz.isCorrect == true ? 'Correct' : 'Incorrect',
              bodyMedium: true,
              fontWeight: FontWeight.w700,
              color: quiz.isCorrect == true
                  ? AppColors.correct
                  : AppColors.incorrect,
            ),

          const SizedBox(height: 10),

          Expanded(
            child: ListView.separated(
              itemCount: q.options.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final option = q.options[i];

                final isSelected = quiz.selected == option;
                final isCorrectOption = option == q.correctAnswer;

                Color borderColor = AppColors.border;

                if (quiz.isCorrect != null) {
                  if (isCorrectOption) {
                    borderColor = AppColors.correct;
                  }
                  if (quiz.selected != null && isSelected && !isCorrectOption) {
                    borderColor = AppColors.incorrect;
                  }
                }

                return InkWell(
                  onTap: quiz.locked ? null : () => quiz.selectAnswer(option),
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: borderColor, width: 2),
                    ),
                    child: TextWidget(
                      option,
                      bodyMedium: true,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 12),

          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: quiz.timeProgress,
              minHeight: 10,
              backgroundColor: AppColors.border,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 6),
          Center(
            child: TextWidget(
              'Time left: ${quiz.secondsLeft}s',
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
