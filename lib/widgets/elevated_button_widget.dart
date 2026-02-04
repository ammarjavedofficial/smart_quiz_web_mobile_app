import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import 'text_widget.dart';

class ElevatedButtonWidget extends StatelessWidget {
  const ElevatedButtonWidget({
    super.key,
    required this.onTap,
    required this.title,
    this.size,
    this.backgroundColor,
    this.fontSize,
    this.fontWeight,
    this.fontColor,
    this.elevation = 0,
    this.widget,
  });

  final VoidCallback? onTap;
  final String title;
  final Size? size;
  final Color? backgroundColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? fontColor;
  final double elevation;
  final Widget? widget;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        elevation: elevation,
        backgroundColor: backgroundColor ?? AppColors.primary,
        foregroundColor: fontColor ?? Colors.white,
        minimumSize: size ?? const Size(350, 48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: widget ??
          TextWidget(
            title,
            color: fontColor ?? Colors.white,
            fontSize: fontSize ?? 14,
            fontWeight: fontWeight ?? FontWeight.w600,
          ),
    );
  }
}
