import 'dart:async';

import 'package:flutter/material.dart';

class Debouncer {
  final int milliseconds;
  Timer? _timer; // Marking _timer as nullable

  Debouncer({required this.milliseconds});

  void debounce(VoidCallback action) {
    _timer?.cancel(); // If _timer is not null, cancel it
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }
}
