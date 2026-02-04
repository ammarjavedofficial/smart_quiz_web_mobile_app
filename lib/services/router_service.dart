import 'package:go_router/go_router.dart';
import '../controllers/authentication_controller.dart';
import '../models/category_model.dart';
import '../views/authentication/login_view.dart';
import '../views/home/home_view.dart';
import '../views/profile/profile_view.dart';
import '../views/ranking/ranking_view.dart';
import '../views/shell/shell_view.dart';
import '../views/quiz/countdown_view.dart';
import '../views/quiz/quiz_view.dart';
import '../models/quiz_result_model.dart';
import '../views/quiz/result_view.dart';

class AppRoutes {
  static const login = '/login';
  static const profile = '/profile';
  static const home = '/home';
  static const ranking = '/ranking';
  static const countdown = '/countdown';
  static const quiz = '/quiz';
  static const quizResult = '/quiz-result';
}

GoRouter buildRouter({required AuthenticationController auth}) {
  return GoRouter(
    initialLocation: AppRoutes.login,
    refreshListenable: auth,
    redirect: (context, state) {
      final loggedIn = auth.isAuthenticated;
      final isOnLogin = state.matchedLocation == AppRoutes.login;

      if (!loggedIn && !isOnLogin) return AppRoutes.login;
      if (loggedIn && isOnLogin) return AppRoutes.home;

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginView(),
      ),

      ShellRoute(
        builder: (context, state, child) => ShellView(child: child),
        routes: [
          GoRoute(
            path: AppRoutes.profile,
            builder: (context, state) => const ProfileView(),
          ),
          GoRoute(
            path: AppRoutes.home,
            builder: (context, state) => const HomeView(),
          ),
          GoRoute(
            path: AppRoutes.ranking,
            builder: (context, state) => const RankingView(),
          ),
        ],
      ),

      GoRoute(
        path: AppRoutes.countdown,
        builder: (context, state) {
          final category = state.extra as CategoryModel;
          return CountdownView(category: category);
        },
      ),
      GoRoute(
        path: AppRoutes.quiz,
        builder: (context, state) {
          final category = state.extra as CategoryModel;
          return QuizView(category: category);
        },
      ),
      GoRoute(
        path: AppRoutes.quizResult,
        builder: (context, state) {
          final result = state.extra as QuizResultModel;
          return ResultView(result: result);
        },
      ),
    ],
  );
}
