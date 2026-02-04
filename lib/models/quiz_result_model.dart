class QuizResultModel {
  final int categoryId;
  final String categoryTitle;
  final int total;
  final int correct;
  final int earnedScore;

  const QuizResultModel({
    required this.categoryId,
    required this.categoryTitle,
    required this.total,
    required this.correct,
    required this.earnedScore,
  });
}
