import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:tap_news/models/article_model.dart';

/// Bundled sample articles (English and Arabic), used when the app runs
/// without a GNews key (demo mode) so every screen stays fully browsable.
///
/// Each fixture entry carries "category" and "lang" tags that mimic
/// GNews filtering. Sources and headlines are fictional.
class DemoData {
  DemoData._();

  static List<({String tag, String lang, ArticleModel article})>? _items;

  static Future<List<({String tag, String lang, ArticleModel article})>>
      _load() async {
    if (_items != null) return _items!;
    final raw = await rootBundle.loadString('assets/demo_articles.json');
    final list = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
    _items = list
        .map(
          (j) => (
            tag: (j['category'] as String? ?? 'general').toLowerCase(),
            lang: (j['lang'] as String? ?? 'en').toLowerCase(),
            article: ArticleModel.fromJson(j),
          ),
        )
        .toList();
    return _items!;
  }

  /// Mimics /api/v4/top-headlines filtering over the demo set.
  static Future<List<ArticleModel>> headlines({
    required String lang,
    String? category,
  }) async {
    final items = await _load();
    return items
        .where((item) {
          if (item.lang != lang) return false;
          if (category != null) return item.tag == category;
          return true;
        })
        .map((item) => item.article)
        .toList();
  }

  /// Mimics /api/v4/search over the demo set.
  static Future<List<ArticleModel>> search(
    String query, {
    required String lang,
  }) async {
    final items = await _load();
    final q = query.toLowerCase();
    return items
        .where((item) {
          if (item.lang != lang) return false;
          final a = item.article;
          return a.title.toLowerCase().contains(q) ||
              a.description.toLowerCase().contains(q) ||
              a.name.toLowerCase().contains(q);
        })
        .map((item) => item.article)
        .toList();
  }
}
