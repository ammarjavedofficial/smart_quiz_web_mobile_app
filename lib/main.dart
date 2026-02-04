import 'package:flutter/material.dart';
import 'app.dart';
import 'helpers/shared_helpers.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();


void main() async {
  await SharedHelpers.initilizeApp();
  runApp(const SmartQuiz());
}