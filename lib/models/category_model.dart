class CategoryModel {
  final int id;        
  final String title;
  final double progress;

  const CategoryModel({
    required this.id,
    required this.title,
    required this.progress,
  });

  CategoryModel copyWith({double? progress}) => CategoryModel(
    id: id,
    title: title,
    progress: progress ?? this.progress,
  );
}
