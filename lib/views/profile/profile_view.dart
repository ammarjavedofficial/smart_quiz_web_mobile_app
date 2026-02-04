import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../constants/app_colors.dart';
import '../../controllers/authentication_controller.dart';
import '../../services/router_service.dart';
import '../../widgets/elevated_button_widget.dart';
import '../../widgets/scaffold_widget.dart';
import '../../widgets/text_widget.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthenticationController>();
    final user = auth.currentUser;

    if (user == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) context.go(AppRoutes.login);
      });

      return const ScaffoldWidget(
        showAppBar: false,
        body: SizedBox.shrink(),
      );
    }

    return ScaffoldWidget(
      showAppBar: true,
      appBarTitle: 'Profile',
      automaticallyImplyLeading: false,
      body: Column(
        children: [
          const SizedBox(height: 16),
          CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage(user.imageUrl),
          ),
          const SizedBox(height: 12),
          TextWidget(
            user.name,
            bodyMedium: true,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
          const SizedBox(height: 4),
          TextWidget(
            user.email,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: 18),

          _tile('Rank', '#${user.rank}'),
          const SizedBox(height: 10),
          _tile('Score', '${user.score}'),

          const Spacer(),

          ElevatedButtonWidget(
            onTap: () {
              auth.logout();
              context.go(AppRoutes.login);
            },
            title: 'Logout',
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _tile(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextWidget(label, color: AppColors.textSecondary),
          ),
          TextWidget(
            value,
            bodyMedium: true,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ],
      ),
    );
  }
}
