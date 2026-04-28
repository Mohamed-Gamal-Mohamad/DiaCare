class ArticleModel {
  final int id;
  final String title;
  final String content;
  final String imageUrl;

  ArticleModel({
    required this.id,
    required this.title,
    required this.content,
    required this.imageUrl,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      content: json['content'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
    );
  }
}
