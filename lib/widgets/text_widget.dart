import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class TextWidget extends StatelessWidget {
  const TextWidget(
    this.title, {
    super.key,
    this.bodyLarge = false,
    this.bodyMedium = false,
    this.color,
    this.textAlign,
    this.fontSize,
    this.fontWeight,
    this.maxLines,
    this.fontStyle,
    this.height,
    this.overflow,
    this.decoration,
    this.softWrap,
  });

  final String title;
  final bool bodyLarge;
  final bool bodyMedium;
  final Color? color;
  final TextAlign? textAlign;
  final double? fontSize;
  final FontWeight? fontWeight;
  final int? maxLines;
  final FontStyle? fontStyle;
  final double? height;
  final TextOverflow? overflow;
  final TextDecoration? decoration;
  final bool? softWrap;

  @override
  Widget build(BuildContext context) {
    TextStyle baseStyle;

    if (bodyLarge) {
      baseStyle = Theme.of(context).textTheme.bodyLarge!;
    } else if (bodyMedium) {
      baseStyle = Theme.of(context).textTheme.bodyMedium!;
    } else {
      baseStyle = Theme.of(context).textTheme.bodySmall!;
    }

    return Text(
      title,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      softWrap: softWrap,
      style: baseStyle.copyWith(
        color: color ?? AppColors.textPrimary,
        fontSize: fontSize,
        fontWeight: fontWeight,
        height: height ?? 1.2,
        fontStyle: fontStyle,
        decoration: decoration,
        decorationColor: AppColors.primary,
      ),
    );
  }
}
