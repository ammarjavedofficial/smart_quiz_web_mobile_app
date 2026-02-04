import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constants/app_colors.dart';

class TextFieldWidget extends StatelessWidget {
  const TextFieldWidget({
    super.key,
    this.hintText = '',
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines = 1,
    this.width,
    this.controller,
    this.textInputAction = TextInputAction.next,
    this.obsecureText = false,
    this.onChanged,
    this.readOnly = false,
    this.inputFormatters,
    this.keyboardType,
    this.onTap,
    this.autofocus = false,
    this.suffixIconConstraints,
    this.onSubmitted,
    this.fillColor,
    this.prefixIconConstraints,
  });

  final String hintText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final int? maxLines;
  final double? width;
  final TextEditingController? controller;
  final TextInputAction textInputAction;
  final bool obsecureText;
  final void Function(String)? onChanged;
  final bool readOnly;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;
  final void Function()? onTap;
  final bool autofocus;
  final BoxConstraints? suffixIconConstraints;
  final void Function(String)? onSubmitted;
  final Color? fillColor;
  final BoxConstraints? prefixIconConstraints;

  @override
  Widget build(BuildContext context) {
    final field = TextField(
      autofocus: autofocus,
      onTap: onTap,
      maxLines: maxLines,
      controller: controller,
      keyboardType: keyboardType,
      textAlignVertical: TextAlignVertical.center,
      textInputAction: textInputAction,
      obscureText: obsecureText,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      readOnly: readOnly,
      inputFormatters: inputFormatters,
      cursorColor: AppColors.primary,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w500,
            fontSize: 14,
            height: 1.2,
            color: AppColors.textPrimary,
          ),
      decoration: InputDecoration(
        hintText: hintText,
        filled: true,
        fillColor: fillColor ?? AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        prefixIconConstraints: prefixIconConstraints ??
            const BoxConstraints(
              minWidth: 44,
              minHeight: 44,
            ),
        prefixIcon: prefixIcon,
        suffixIconConstraints: suffixIconConstraints ??
            const BoxConstraints(
              minWidth: 44,
              minHeight: 44,
            ),
        suffixIcon: suffixIcon,
      ),
    );

    if (width == null) return field;

    return SizedBox(width: width, child: field);
  }
}
