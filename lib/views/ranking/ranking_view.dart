import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../constants/app_colors.dart';
import '../../controllers/authentication_controller.dart';
import '../../controllers/ranking_controller.dart';
import '../../widgets/scaffold_widget.dart';
import '../../widgets/text_widget.dart';

class RankingView extends StatelessWidget {
  const RankingView({super.key});

  @override
  Widget build(BuildContext context) {
    final ranking = context.watch<RankingController>();
    final auth = context.watch<AuthenticationController>();
    final currentUser = auth.currentUser!;

    return ScaffoldWidget(
      showAppBar: true,
      appBarTitle: 'Ranking',
      automaticallyImplyLeading: false,

      body: ranking.loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.separated(
              itemCount: ranking.users.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final u = ranking.users[i];
                final isMe = u.username == currentUser.name;

                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isMe ? AppColors.primary : AppColors.border,
                      width: isMe ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundImage: NetworkImage(u.imageUrl),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextWidget(
                          u.username,
                          bodyMedium: true,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      TextWidget(
                        '#${u.rank}',
                        bodyMedium: true,
                        fontWeight: FontWeight.w800,
                        color: isMe ? AppColors.primary : AppColors.textSecondary,
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
