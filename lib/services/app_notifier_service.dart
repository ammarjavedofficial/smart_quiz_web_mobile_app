import 'dart:ui';

import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../main.dart';
import '../widgets/inkwell_widget.dart';
import '../widgets/text_widget.dart';

class AppNotifier {
  static OverlayEntry? _entry;
  static OverlayEntry? _entryAction;

  static AnimationController? _toastAnimationController;
  static AnimationController? _actionToastAnimationController;

  static void showOverlayToast({
    required String title,
    IconData? icon,
    Color? iconColor,
    Color? backgroundColor,
    Duration duration = const Duration(seconds: 3),
    ToastPosition position = ToastPosition.bottomRight,
    ToastStyle style = ToastStyle.normal,
  }) {
    _entry?.remove();
    _toastAnimationController?.dispose();

    final overlay = navigatorKey.currentState?.overlay;
    if (overlay == null) return;

    _toastAnimationController = AnimationController(
      vsync: overlay,
      duration: const Duration(milliseconds: 300),
    );

    final curved = CurvedAnimation(
      parent: _toastAnimationController!,
      curve: Curves.easeOutBack,
    );

    final Color bgColor;
    final Color icoColor;
    final IconData ico;

    switch (style) {
      case ToastStyle.success:
        bgColor = AppColors.success.withValues(alpha:  0.9);
        icoColor = AppColors.successLight;
        ico = icon ?? Icons.check_circle_rounded;
        break;
      case ToastStyle.error:
        bgColor = AppColors.error.withValues(alpha:  0.9);
        icoColor = AppColors.errorLight;
        ico = icon ?? Icons.error_rounded;
        break;
      case ToastStyle.warning:
        bgColor = AppColors.warning.withValues(alpha:  0.9);
        icoColor = AppColors.warning;
        ico = icon ?? Icons.warning_rounded;
        break;
      case ToastStyle.normal:
      // ignore: unreachable_switch_default
      default:
        bgColor = backgroundColor ?? AppColors.textPrimary.withValues(alpha:  0.9);
        icoColor = iconColor ?? AppColors.primary;
        ico = icon ?? Icons.info_rounded;
    }

    _entry = OverlayEntry(
      builder: (context) {
        return Positioned(
          top: position == ToastPosition.topCenter ? 60 : null,
          bottom: position == ToastPosition.bottomRight ? 60 : null,
          left: position == ToastPosition.topCenter
              ? MediaQuery.of(context).size.width * 0.1
              : position == ToastPosition.bottomRight
                  ? MediaQuery.of(context).size.width * 0.7
                  : 60,
          right: position == ToastPosition.topCenter
              ? MediaQuery.of(context).size.width * 0.1
              : position == ToastPosition.bottomRight
                  ? 60
                  : null,
          child: FadeTransition(
            opacity: curved,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.9, end: 1.0).animate(curved),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      bgColor.withValues(alpha:  0.95),
                      bgColor.withValues(alpha:  0.85),
                    ],
                  ),
                  border: Border.all(
                    color: Colors.white.withValues(alpha:  0.10),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha:  0.25),
                      blurRadius: 20,
                      spreadRadius: 5,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: icoColor.withValues(alpha:  0.2),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: icoColor.withValues(alpha:  0.3),
                              ),
                            ),
                            child: Icon(
                              ico,
                              color: icoColor,
                              size: 18,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextWidget(
                              title,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(width: 8),
                          InkWellWidget(
                            onTap: _dismissToast,
                            child: Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha:  0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.close_rounded,
                                size: 16,
                                color: Colors.white.withValues(alpha:  0.6),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );

    overlay.insert(_entry!);
    _toastAnimationController!.forward();

    Future.delayed(duration, () async {
      await _dismissToast();
    });
  }

  static Future<void> _dismissToast() async {
    if (_entry == null) return;

    if (_toastAnimationController != null) {
      try {
        await _toastAnimationController!.reverse();
      } catch (_) {}
    }

    _entry?.remove();
    _entry = null;
    _toastAnimationController?.dispose();
    _toastAnimationController = null;
  }

  static void showOverlayToastWithAction({
    required String title,
    required String actionLabel,
    required VoidCallback onAction,
    IconData? icon,
    Color? buttonColor,
    Duration duration = const Duration(seconds: 10),
    ToastPosition position = ToastPosition.bottomRight,
  }) {
    _entryAction?.remove();
    _actionToastAnimationController?.dispose();

    final overlay = navigatorKey.currentState?.overlay;
    if (overlay == null) return;

    _actionToastAnimationController = AnimationController(
      vsync: overlay,
      duration: const Duration(milliseconds: 300),
    );

    final curved = CurvedAnimation(
      parent: _actionToastAnimationController!,
      curve: Curves.easeOutBack,
    );

    Future<void> dismissActionToast() async {
      if (_entryAction == null) return;

      if (_actionToastAnimationController != null) {
        try {
          await _actionToastAnimationController!.reverse();
        } catch (_) {}
      }

      _entryAction?.remove();
      _entryAction = null;
      _actionToastAnimationController?.dispose();
      _actionToastAnimationController = null;
    }

    final accent = buttonColor ?? AppColors.primary;

    _entryAction = OverlayEntry(
      builder: (context) {
        return Positioned(
          bottom: position == ToastPosition.bottomRight ? 60 : null,
          left: position == ToastPosition.bottomRight
              ? MediaQuery.of(context).size.width * 0.6
              : 60,
          right: position == ToastPosition.bottomRight ? 60 : null,
          child: FadeTransition(
            opacity: curved,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.9, end: 1.0).animate(curved),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 500),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.textPrimary.withValues(alpha:  0.95),
                      AppColors.textPrimary.withValues(alpha:  0.85),
                    ],
                  ),
                  border: Border.all(
                    color: Colors.white.withValues(alpha:  0.1),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha:  0.35),
                      blurRadius: 25,
                      spreadRadius: 5,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: accent.withValues(alpha:  0.2),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: accent.withValues(alpha:  0.3),
                                  ),
                                ),
                                child: Icon(
                                  icon ?? Icons.info_rounded,
                                  color: accent,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: TextWidget(
                                  title,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                ),
                              ),
                              Material(
                                color: Colors.transparent,
                                child: InkWellWidget(
                                  onTap: dismissActionToast,
                                  child: Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(alpha:  0.1),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.close_rounded,
                                      size: 18,
                                      color: Colors.white.withValues(alpha:  0.6),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              const Spacer(),
                              Material(
                                color: Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                                child: InkWellWidget(
                                  onTap: dismissActionToast,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 24,
                                      vertical: 12,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(alpha:  0.1),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: Colors.white.withValues(alpha:  0.2),
                                      ),
                                    ),
                                    child: TextWidget(
                                      'Dismiss',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white.withValues(alpha:  0.85),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Material(
                                color: Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                                child: InkWellWidget(
                                  onTap: () {
                                    onAction();
                                    dismissActionToast();
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 32,
                                      vertical: 12,
                                    ),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          accent.withValues(alpha:  0.9),
                                          accent.withValues(alpha:  0.7),
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: accent.withValues(alpha:  0.3),
                                      ),
                                    ),
                                    child: TextWidget(
                                      actionLabel,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );

    overlay.insert(_entryAction!);
    _actionToastAnimationController!.forward();

    Future.delayed(duration, () async {
      await dismissActionToast();
    });
  }
}

enum ToastPosition { topCenter, bottomRight }
enum ToastStyle { normal, success, error, warning }
