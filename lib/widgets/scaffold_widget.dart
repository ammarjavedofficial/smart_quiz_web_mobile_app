import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../constants/app_colors.dart';
import '../constants/app_images.dart';
import 'inkwell_widget.dart';
import 'text_widget.dart';

class ScaffoldWidget extends StatelessWidget {
  const ScaffoldWidget({
    super.key,
    required this.body,
    this.useSingleChildScrollView = false,
    this.appBarTitle = '',
    this.showAppBar = true,
    this.bottomSheet,
    this.padding,
    this.automaticallyImplyLeading = true,
    this.resizeToAvoidBottomInset,
    this.bottomNavigationBar,
    this.backgroundColor,
    this.extendBodyBehindAppBar = false,
    this.onPopInvokedWithResult,
    this.showLogo = true,
    this.actions,
    this.floatingActionButton,
    this.titleWidget,
  });

  final Widget body;
  final bool useSingleChildScrollView;
  final String appBarTitle;
  final bool showAppBar;
  final Widget? bottomSheet;
  final EdgeInsets? padding;
  final bool automaticallyImplyLeading;
  final bool? resizeToAvoidBottomInset;
  final Widget? bottomNavigationBar;
  final Color? backgroundColor;
  final bool extendBodyBehindAppBar;
  final void Function(bool, dynamic)? onPopInvokedWithResult;
  final bool showLogo;
  final List<Widget>? actions;
  final Widget? floatingActionButton;
  final Widget? titleWidget;

  @override
  Widget build(BuildContext context) {
    final safePadding =
        padding ?? const EdgeInsets.symmetric(horizontal: 12);

    return PopScope(
      onPopInvokedWithResult: onPopInvokedWithResult,
      child: Scaffold(
        resizeToAvoidBottomInset: resizeToAvoidBottomInset,
        extendBodyBehindAppBar: extendBodyBehindAppBar,
        backgroundColor: backgroundColor ?? AppColors.background,
        floatingActionButton: floatingActionButton,
        appBar: showAppBar
            ? AppBar(
                iconTheme: IconThemeData(
                  color: AppColors.textPrimary.withValues(alpha:  0.9),
                ),
                backgroundColor: Colors.transparent,
                surfaceTintColor: Colors.transparent,
                shadowColor: Colors.transparent,
                elevation: 0,
                scrolledUnderElevation: 0,
                leadingWidth: 160,
                automaticallyImplyLeading: false, // we handle leading manually
                flexibleSpace: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.surface.withValues(alpha:  0.98),
                        AppColors.surface.withValues(alpha:  0.92),
                      ],
                    ),
                    border: const Border(
                      bottom: BorderSide(
                        color: AppColors.border,
                        width: 1,
                      ),
                    ),
                  ),
                  child: ClipRect(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: const SizedBox.expand(),
                    ),
                  ),
                ),
                leading: Container(
                  margin: const EdgeInsets.only(left: 16),
                  child: Row(
                    children: [
                      if (automaticallyImplyLeading) ...[
                        SizedBox(
                          width: 36,
                          height: 36,
                          child: Material(
                            color: AppColors.surface,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                              side: const BorderSide(color: AppColors.border),
                            ),
                            child: InkWellWidget(
                              onTap: context.canPop,
                              child: const Icon(
                                Icons.arrow_back_rounded,
                                color: AppColors.textPrimary,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                      if (showLogo) ...[
                        Center(
                          child: Image.asset(
                            AppImages.logo,
                            width: 28,
                            height: 28,
                          ),
                        ),
                        const SizedBox(width: 12),
                      ],
                    ],
                  ),
                ),
                title: titleWidget ??
                    TextWidget(
                      appBarTitle,
                      bodyMedium: true,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                centerTitle: true,
                actions: actions,
              )
            : null,
        bottomSheet: bottomSheet,
        body: SafeArea(
          child: useSingleChildScrollView
              ? SingleChildScrollView(
                  padding: safePadding,
                  child: body,
                )
              : Padding(
                  padding: safePadding,
                  child: body,
                ),
        ),
        bottomNavigationBar: bottomNavigationBar,
      ),
    );
  }
}
