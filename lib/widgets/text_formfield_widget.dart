import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constants/app_colors.dart';
import '../extensions/form_extensions.dart';

class TextFormFieldWidget extends StatelessWidget {
  const TextFormFieldWidget({
    super.key,
    this.hintText = '',
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines,
    this.width,
    this.controller,
    this.textInputAction = TextInputAction.next,
    this.obsecureText = false,
    this.onChanged,
    this.readOnly = false,
    this.isEmail = false,
    this.isPassword = false,
    this.isDate = false,
    this.isFile = false,
    this.inputFormatters,
    this.keyboardType,
    this.onTap,
    required this.validatortext,
    this.initialValue,
    this.labelText,
    this.fillColor,
    this.prefixIconConstraints,
    this.callback,
    this.errorTextColor,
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
  final String validatortext;
  final bool isEmail;
  final bool isPassword;
  final bool isDate;
  final bool isFile;
  final String? initialValue;
  final String? labelText;
  final Color? fillColor;
  final BoxConstraints? prefixIconConstraints;
  final String? Function(String?)? callback;
  final Color? errorTextColor;

  @override
  Widget build(BuildContext context) {
    final field = TextFormField(
      onTap: onTap,
      maxLines: maxLines ?? 1,
      controller: controller,
      initialValue: controller == null ? initialValue : null,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        fontFamily: 'Inter',
        fontWeight: FontWeight.w500,
        fontSize: 14,
        height: 1.2,
        color: AppColors.textPrimary,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return isDate
              ? 'Choose $validatortext'
              : isFile
              ? 'Choose $validatortext'
              : 'Type $validatortext';
        }

        if (isEmail && !value.isValidEmail) {
          return 'Type valid email';
        }

        if (isPassword && !value.isValidPasswordLength) {
          return 'Password should be greater than 7 characters';
        }

        if (callback != null) {
          return callback!(value);
        }

        return null;
      },
      keyboardType: keyboardType,
      textAlignVertical: TextAlignVertical.center,
      textInputAction: textInputAction,
      obscureText: obsecureText,
      onChanged: onChanged,
      readOnly: readOnly,
      inputFormatters: inputFormatters,
      cursorColor: AppColors.primary,
      decoration: InputDecoration(
        filled: true,
        fillColor: fillColor ?? AppColors.surface,
        hintText: hintText,
        labelText: labelText,
        floatingLabelBehavior: FloatingLabelBehavior.always,

        errorStyle: TextStyle(
          color: errorTextColor ?? AppColors.error,
          fontSize: 12,
          height: 1.2,
        ),

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),

        prefixIconConstraints:
            prefixIconConstraints ??
            const BoxConstraints(minWidth: 44, minHeight: 44),
        prefixIcon: prefixIcon,

        suffixIconConstraints: const BoxConstraints(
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
