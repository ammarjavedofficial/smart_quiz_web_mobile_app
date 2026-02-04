class RankingUserModel {
  final int rank;
  final String username;
  final String imageUrl;

  const RankingUserModel({
    required this.rank,
    required this.username,
    required this.imageUrl,
  });

  factory RankingUserModel.fromJson(Map<String, dynamic> json) {
    return RankingUserModel(
      rank: json['rank'] as int,
      username: json['username'] as String,
      imageUrl: json['imageUrl'] as String,
    );
  }
}
