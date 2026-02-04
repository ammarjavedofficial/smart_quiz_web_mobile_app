import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../constants/app_colors.dart';
import '../../controllers/authentication_controller.dart';
import '../../controllers/home_controller.dart';
import '../../controllers/quiz_controller.dart';
import '../../models/quiz_result_model.dart';
import '../../services/router_service.dart';
import '../../widgets/elevated_button_widget.dart';
import '../../widgets/scaffold_widget.dart';
import '../../widgets/text_widget.dart';

class ResultView extends StatelessWidget {
  const ResultView({super.key, required this.result});

  final QuizResultModel result;

  @override
  Widget build(BuildContext context) {
    final percent =
        result.total == 0 ? 0 : ((result.correct / result.total) * 100).round();

    return ScaffoldWidget(
      showAppBar: true,
      appBarTitle: 'Result',
      automaticallyImplyLeading: false,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 12),
          TextWidget(
            result.categoryTitle,
            bodyLarge: true,
            fontWeight: FontWeight.w800,
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget(
                  'Score: ${result.earnedScore}',
                  bodyMedium: true,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
                const SizedBox(height: 6),
                TextWidget(
                  'Correct: ${result.correct}/${result.total} ($percent%)',
                  color: AppColors.textSecondary,
                ),
              ],
            ),
          ),
          const Spacer(),
          ElevatedButtonWidget(
            onTap: () {
              context.read<AuthenticationController>().addScore(result.earnedScore);

              final progress =
                  result.total == 0 ? 0.0 : (result.correct / result.total);
              context.read<HomeController>().updateProgress(
                    categoryId: result.categoryId,
                    progress: progress,
                  );

              context.read<QuizController>().reset();

              context.go(AppRoutes.home);
            },
            title: 'Back to Home',
          ),
        ],
      ),
    );
  }
}
