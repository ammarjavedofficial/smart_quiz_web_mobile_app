import 'package:flutter/foundation.dart';

import '../models/category_model.dart';


class HomeController extends ChangeNotifier {
  HomeController() {
    _categories = const [
      CategoryModel(id: 9, title: 'General Knowledge', progress: 0.0),
      CategoryModel(id: 18, title: 'Computer Science', progress: 0.0),
      CategoryModel(id: 17, title: 'Science & Nature', progress: 0.0),
      CategoryModel(id: 19, title: 'Mathematics', progress: 0.0),
      CategoryModel(id: 22, title: 'Geography', progress: 0.0),
      CategoryModel(id: 23, title: 'History', progress: 0.0),
      CategoryModel(id: 24, title: 'Politics', progress: 0.0),
      CategoryModel(id: 25, title: 'Art', progress: 0.0),
      CategoryModel(id: 26, title: 'Celebrities', progress: 0.0),
      CategoryModel(id: 27, title: 'Animals', progress: 0.0),
    ];
  }

  late List<CategoryModel> _categories;

  List<CategoryModel> get categories => List.unmodifiable(_categories);

  void updateProgress({
    required int categoryId,
    required double progress,
  }) {
    final p = progress.clamp(0.0, 1.0);

    _categories = _categories.map((c) {
      if (c.id != categoryId) return c;
      return c.copyWith(progress: p);
    }).toList();

    notifyListeners();
  }
}
