class Article {
  final int id;
  final String title;
  final String author;
  final String url;
  final String imageUrl;
  final String summary;
  final String publishedAt;
  final String updateAt;

  Article({
    required this.id,
    required this.title,
    required this.author,
    required this.url,
    required this.imageUrl,
    required this.summary,
    required this.publishedAt,
    required this.updateAt,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'],
      title: json['title'] ?? 'No Title',
      author: json['author'] ?? '',
      url: json['url'] ?? '',
      imageUrl: json['image_url'] ?? '',
      summary: json['summary'] ?? 'No Summary',
      publishedAt: json['published_at'] ?? '',
      updateAt: json['updated_at'] ?? '',
    );
  }
}