import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../constants/app_colors.dart';
import '../../models/category_model.dart';
import '../../services/router_service.dart';
import '../../widgets/scaffold_widget.dart';
import '../../widgets/text_widget.dart';

class CountdownView extends StatefulWidget {
  const CountdownView({super.key, required this.category});

  final CategoryModel category;

  @override
  State<CountdownView> createState() => _CountdownViewState();
}

class _CountdownViewState extends State<CountdownView> {
  int _count = 3;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_count <= 1) {
        t.cancel();
        if (mounted) {
          context.go(AppRoutes.quiz, extra: widget.category);
        }
      } else {
        setState(() => _count -= 1);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      showAppBar: false,
      body: Center(
        child: TextWidget(
          '$_count',
          bodyLarge: true,
          fontSize: 90,
          fontWeight: FontWeight.w800,
          color: AppColors.primary,
        ),
      ),
    );
  }
}
