import 'dart:async';
import 'package:flutter/material.dart';
import '../dependencies/injection_container.dart';

class SharedHelpers {
  static Future<void> initilizeApp() async {
    WidgetsFlutterBinding.ensureInitialized();
    await InjectionContainer.setupLocator();
  }
}
