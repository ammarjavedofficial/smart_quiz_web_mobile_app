import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'controllers/authentication_controller.dart';
import 'controllers/home_controller.dart';
import 'controllers/quiz_controller.dart';
import 'controllers/ranking_controller.dart';
import 'services/router_service.dart';
import 'theme/native_theme.dart';

class SmartQuiz extends StatelessWidget {
  const SmartQuiz({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthenticationController()),
        ChangeNotifierProvider(create: (_) => HomeController()),
        ChangeNotifierProvider(create: (_) => QuizController()),
        ChangeNotifierProvider(create: (_) => RankingController()..load()),
      ],
      child: Builder(
        builder: (context) {
          final router = buildRouter(
            auth: context.read<AuthenticationController>(),
          );

          return MaterialApp.router(
            title: 'SmartQuiz',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            routerConfig: router,
          );
        },
      ),
    );
  }
}
