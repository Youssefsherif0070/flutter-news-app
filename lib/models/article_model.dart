/// A single news article from GNews (or the bundled demo data).
class ArticleModel {
  /// Name of the publishing source (e.g. "BBC News").
  final String name;
  final String title;

  /// GNews field "image" (NewsAPI called it "urlToImage"; both parse).
  final String urlToImage;
  final String url;
  final String description;
  final String author;
  final String content;
  final DateTime? publishedAt;

  const ArticleModel({
    required this.name,
    required this.title,
    required this.urlToImage,
    this.url = '',
    this.description = '',
    this.author = '',
    this.content = '',
    this.publishedAt,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    final source = json['source'];
    return ArticleModel(
      name: (source is Map ? source['name'] as String? : null) ??
          'Unknown source',
      title: (json['title'] as String?) ?? 'Untitled',
      urlToImage: (json['image'] as String?) ??
          (json['urlToImage'] as String?) ??
          '',
      url: (json['url'] as String?) ?? '',
      description: (json['description'] as String?) ?? '',
      author: (json['author'] as String?) ?? '',
      content: (json['content'] as String?) ?? '',
      publishedAt:
          DateTime.tryParse((json['publishedAt'] as String?) ?? ''),
    );
  }

  Map<String, dynamic> toJson() => {
        'source': {'name': name},
        'title': title,
        'image': urlToImage,
        'url': url,
        'description': description,
        'author': author,
        'content': content,
        'publishedAt': publishedAt?.toIso8601String(),
      };
}
