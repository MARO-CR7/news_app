class ArticleModel {
  final String imageUrl;
  final String title;
  final String description;
  final String author;
  final String publishedAt;
  final String content;

  ArticleModel({
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.author,
    required this.publishedAt,
    required this.content,
  });
}

class Article {
  final List<ArticleModel> articles;

  new({required this.articles});

  factory Article.fromJson(Map<String, dynamic> json) {
    final tempList = json["articles"].map<ArticleModel>(
      (item) => ArticleModel(
        imageUrl: item["imageUrl"],
        title: item["title"],
        description: item["description"],
        author: item["author"],
        publishedAt: item["publishedAt"],
        content: item["content"],
      ),
    ).toList();

    return Article(articles: tempList);
  }
}
