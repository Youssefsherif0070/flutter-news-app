import 'package:flutter_test/flutter_test.dart';
import 'package:tap_news/models/article_model.dart';

void main() {
  group('ArticleModel.fromJson', () {
    test('parses a complete NewsAPI article', () {
      final article = ArticleModel.fromJson({
        'source': {'name': 'BBC News'},
        'author': 'Jane Doe',
        'title': 'A headline',
        'description': 'A short summary',
        'url': 'https://example.com/story',
        'urlToImage': 'https://example.com/image.jpg',
        'publishedAt': '2026-11-28T10:30:00Z',
        'content': 'The body [+1234 chars]',
      });

      expect(article.name, 'BBC News');
      expect(article.title, 'A headline');
      expect(article.description, 'A short summary');
      expect(article.url, 'https://example.com/story');
      expect(article.urlToImage, 'https://example.com/image.jpg');
      expect(article.author, 'Jane Doe');
      expect(article.publishedAt, DateTime.utc(2026, 11, 28, 10, 30));
    });

    test('survives missing and null fields', () {
      final article = ArticleModel.fromJson({
        'source': null,
        'title': null,
        'urlToImage': null,
      });

      expect(article.name, 'Unknown source');
      expect(article.title, 'Untitled');
      expect(article.urlToImage, '');
      expect(article.url, '');
      expect(article.publishedAt, isNull);
    });

    test('round-trips through toJson', () {
      final original = ArticleModel.fromJson({
        'source': {'name': 'Reuters'},
        'title': 'Round trip',
        'url': 'https://example.com/a',
        'publishedAt': '2026-11-27T08:00:00Z',
      });
      final restored = ArticleModel.fromJson(original.toJson());

      expect(restored.name, original.name);
      expect(restored.title, original.title);
      expect(restored.url, original.url);
      expect(restored.publishedAt, original.publishedAt);
    });
  });
}
