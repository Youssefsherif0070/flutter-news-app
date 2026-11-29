import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tap_news/models/article_model.dart';

/// Saved (hearted) articles, persisted on device with SharedPreferences
/// so they survive app restarts.
class LikedStore {
  LikedStore._();

  static const String _prefsKey = 'liked_articles';

  static final ValueNotifier<List<ArticleModel>> liked =
      ValueNotifier(const []);

  /// Call once before runApp.
  static Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_prefsKey);
    if (raw == null || raw.isEmpty) return;
    try {
      final list = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
      liked.value = list.map(ArticleModel.fromJson).toList();
    } catch (_) {
      // Corrupted cache: start with an empty list instead of crashing.
    }
  }

  static bool isLiked(ArticleModel article) => liked.value.any(
        (a) => a.url == article.url && a.title == article.title,
      );

  /// Adds or removes the article. Returns true when it is now saved.
  static Future<bool> toggle(ArticleModel article) async {
    final exists = isLiked(article);
    final next = List<ArticleModel>.from(liked.value);
    if (exists) {
      next.removeWhere(
        (a) => a.url == article.url && a.title == article.title,
      );
    } else {
      next.add(article);
    }
    liked.value = next;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _prefsKey,
      jsonEncode(next.map((a) => a.toJson()).toList()),
    );
    return !exists;
  }
}
