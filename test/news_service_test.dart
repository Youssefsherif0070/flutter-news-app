import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tap_news/l10n/app_strings.dart';
import 'package:tap_news/services/news_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    dotenv.testLoad(fileInput: '');
  });

  group('NewsService.parseArticles', () {
    test('parses the GNews response shape (image field)', () {
      final parsed = NewsService.parseArticles({
        'articles': [
          {
            'title': 'A story',
            'description': 'About it',
            'content': 'Full text',
            'url': 'https://example.com/a',
            'image': 'https://example.com/a.jpg',
            'publishedAt': '2026-11-29T10:00:00Z',
            'source': {'name': 'Example', 'url': 'https://example.com'},
          },
        ],
      });
      expect(parsed, hasLength(1));
      expect(parsed.single.title, 'A story');
      expect(parsed.single.name, 'Example');
      expect(parsed.single.urlToImage, 'https://example.com/a.jpg');
      expect(parsed.single.url, 'https://example.com/a');
      expect(parsed.single.content, 'Full text');
    });

    test('keeps supporting the legacy urlToImage field', () {
      final parsed = NewsService.parseArticles({
        'articles': [
          {
            'title': 'Old shape',
            'description': '',
            'content': '',
            'url': 'https://example.com/old',
            'urlToImage': 'https://example.com/old.jpg',
            'publishedAt': '',
            'source': {'name': 'Wire'},
          },
        ],
      });
      expect(parsed.single.urlToImage, 'https://example.com/old.jpg');
    });

    test('ignores malformed entries in the articles list', () {
      final parsed = NewsService.parseArticles({
        'articles': [
          'not a map',
          {
            'title': 'Real one',
            'description': '',
            'content': '',
            'url': 'https://example.com/real',
            'image': '',
            'publishedAt': '',
            'source': {'name': 'Wire'},
          },
        ],
      });
      expect(parsed, hasLength(1));
      expect(parsed.single.title, 'Real one');
    });
  });

  group('NewsService demo mode', () {
    test('runs in demo mode when GNEWS_API_KEY is not provided', () {
      expect(NewsService.isDemoMode, isTrue);
    });

    test('demo mode serves localized articles without a network call', () async {
      final service = NewsService();
      final english = await service.topHeadlines();
      AppStrings.locale.value = const Locale('ar');
      final arabic = await service.topHeadlines();
      AppStrings.locale.value = const Locale('en');
      expect(english, isNotEmpty);
      expect(arabic, isNotEmpty);
      expect(
        arabic.every((a) => !RegExp(r'^[A-Za-z ]+$').hasMatch(a.title)),
        isTrue,
        reason: 'Arabic demo set should not be English text',
      );
    });
  });
}
