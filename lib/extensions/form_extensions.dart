import 'package:flutter/services.dart';

extension FormValidators on String {
  bool get isValidEmail {
    final emailRegExp = RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
    return emailRegExp.hasMatch(this);
  }

  bool get isValidName {
    final nameRegExp =
        RegExp(r"^\s*([A-Za-z]{1,}([\.,] |[-']| ))+[A-Za-z]+\.?\s*$");
    return nameRegExp.hasMatch(this);
  }

  bool get isValidPassword {
    final passwordRegExp = RegExp(
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\><*~]).{8,}/pre>');
    return passwordRegExp.hasMatch(this);
  }

  bool get isValidPasswordLength {
    return length > 7;
  }

  bool get isNotNull {
    return isNotEmpty;
  }

  bool get isValidPhone {
    final phoneRegExp = RegExp(r"^\+?0[0-9]{10}$");
    return phoneRegExp.hasMatch(this);
  }
}

extension FormTextInputFormatter on TextInputFormatter {
  static final _emailRegex = RegExp(r'^[A-Za-z0-9@.,]+$');
  static final _alphabetsRegex = RegExp(r'^[A-Za-z ]+');
  static final _numbersRegex = RegExp(r'^[0-9.]+');

  static TextInputFormatter get email {
    return FilteringTextInputFormatter.allow(_emailRegex);
  }

  static TextInputFormatter get onlyAlphabets {
    return FilteringTextInputFormatter.allow(_alphabetsRegex);
  }

  static TextInputFormatter get onlyNumbers {
    return FilteringTextInputFormatter.allow(_numbersRegex);
  }
}
