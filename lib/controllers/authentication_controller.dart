import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/user_model.dart';

class AuthenticationController extends ChangeNotifier {
  bool _isSigning = false;
  bool get isSigning => _isSigning;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  UserModel? _currentUser;
  UserModel? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;

  static const _allowedEmail = 'test@gmail.com';
  static const _allowedPassword = 'Test@123';

  bool _showPassword = false;
  bool get showPassword => _showPassword;

  void togglePasswordVisibility() {
    _showPassword = !_showPassword;
    notifyListeners();
  }

  void resetPasswordVisibility() {
    _showPassword = false;
    notifyListeners();
  }

  Future<bool> login({required String email, required String password}) async {
    if (_isSigning) return false;

    _errorMessage = null;
    _isSigning = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 400));

    final ok = email.trim() == _allowedEmail && password == _allowedPassword;
    if (!ok) {
      _isSigning = false;
      _errorMessage = 'Invalid email, please try again';
      notifyListeners();
      return false;
    }

    _currentUser = const UserModel(
      name: 'Test User',
      email: _allowedEmail,
      imageUrl: 'https://i.pravatar.cc/300?img=12',
      rank: 7,
      score: 120,
    );

    _isSigning = false;
    notifyListeners();
    return true;
  }

  void logout() {
    _currentUser = null;
    _errorMessage = null;
    _showPassword = false;
    notifyListeners();
  }

  void addScore(int delta) {
    if (_currentUser == null) return;
    _currentUser = _currentUser!.copyWith(score: _currentUser!.score + delta);
    notifyListeners();
  }

  void updateRank(int rank) {
    if (_currentUser == null) return;
    _currentUser = _currentUser!.copyWith(rank: rank);
    notifyListeners();
  }
}
