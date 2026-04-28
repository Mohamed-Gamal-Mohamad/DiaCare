class AddArticleRequestModel {
  final int id;
  final String title;
  final String content;
  final String category;
  final String imageUrl;
  final String publishDate;

  AddArticleRequestModel({
    this.id = 0,
    required this.title,
    required this.content,
    required this.category,
    required this.imageUrl,
    required this.publishDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'category': category,
      'imageUrl': imageUrl,
      'publishDate': publishDate,
    };
  }
}
