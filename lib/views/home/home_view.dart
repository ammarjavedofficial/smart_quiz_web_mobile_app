import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../constants/app_colors.dart';
import '../../controllers/authentication_controller.dart';
import '../../controllers/home_controller.dart';
import '../../services/router_service.dart';
import '../../widgets/scaffold_widget.dart';
import '../../widgets/text_widget.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthenticationController>();
    final home = context.watch<HomeController>();
    final user = auth.currentUser!;

    return ScaffoldWidget(
      showAppBar: true,
      appBarTitle: 'Home',
      automaticallyImplyLeading: false,
      body: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundImage: NetworkImage(user.imageUrl),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget(
                      user.name,
                      bodyMedium: true,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                    const SizedBox(height: 2),
                    TextWidget(
                      'Rank #${user.rank} • Score ${user.score}',
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          Expanded(
            child: ListView.separated(
              itemCount: home.categories.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final c = home.categories[i];

                return InkWell(
                  onTap: () {
                    context.go(AppRoutes.countdown, extra: c);
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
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
                          c.title,
                          bodyMedium: true,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: c.progress,
                            minHeight: 8,
                            backgroundColor: AppColors.border,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        TextWidget(
                          '${(c.progress * 100).round()}% completed',
                          color: AppColors.textMuted,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
