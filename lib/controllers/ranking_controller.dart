import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../models/ranking_user_model.dart';

class RankingController extends ChangeNotifier {
  bool _loading = false;
  bool get loading => _loading;

  List<RankingUserModel> _users = const [];
  List<RankingUserModel> get users => List.unmodifiable(_users);

  Future<void> load() async {
    _loading = true;
    notifyListeners();

    final raw = await rootBundle.loadString('assets/mock/ranking_users.json');
    final list = (json.decode(raw) as List).cast<Map<String, dynamic>>();

    _users = list.map(RankingUserModel.fromJson).toList()
      ..sort((a, b) => a.rank.compareTo(b.rank));

    _loading = false;
    notifyListeners();
  }
}
