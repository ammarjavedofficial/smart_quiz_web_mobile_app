class UserModel {
  final String name;
  final String email;
  final String imageUrl;
  final int rank;
  final int score;

  const UserModel({
    required this.name,
    required this.email,
    required this.imageUrl,
    required this.rank,
    required this.score,
  });

  UserModel copyWith({int? rank, int? score}) {
    return UserModel(
      name: name,
      email: email,
      imageUrl: imageUrl,
      rank: rank ?? this.rank,
      score: score ?? this.score,
    );
  }
}
