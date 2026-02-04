class QuestionModel {
  final String question;
  final List<String> options;
  final String correctAnswer;

  const QuestionModel({
    required this.question,
    required this.options,
    required this.correctAnswer,
  });
}
