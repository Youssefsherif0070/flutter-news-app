import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:tap_news/data/demo_data.dart';
import 'package:tap_news/l10n/app_strings.dart';
import 'package:tap_news/models/article_model.dart';

/// Thrown when GNews can't be reached or rejects the request.
/// Carries a message that is safe to show in the UI.
class NewsApiException implements Exception {
  NewsApiException(this.message);
  final String message;

  @override
  String toString() => message;
}

/// GNews client (https://gnews.io, docs: https://docs.gnews.io).
///
/// The API key is NOT in source control. It lives in a gitignored `.env`
/// file (see .env.example) and is loaded with flutter_dotenv:
///
///   GNEWS_API_KEY=your_key_here
///
/// It is sent in the `X-Api-Key` header (GNews supports this and it keeps
/// the key out of URLs, logs and crash reports). It is never printed.
///
/// Without a key the app runs in demo mode on bundled sample data,
/// so every screen stays browsable.
class NewsService {
  static const String _baseUrl = 'https://gnews.io/api/v4';

  static String get _apiKey => dotenv.env['GNEWS_API_KEY'] ?? '';

  /// True when no key was provided: the app runs on bundled demo data.
  static bool get isDemoMode => _apiKey.isEmpty;

  final Dio _dio;

  NewsService({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                connectTimeout: const Duration(seconds: 10),
                receiveTimeout: const Duration(seconds: 15),
              ),
            );

  /// Topics backed by a real GNews top-headlines category.
  static const Map<String, String> _gnewsCategories = {
    'business': 'business',
    'entertainment': 'entertainment',
    'health': 'health',
    'lifestyle': 'general',
    'science': 'science',
    'sports': 'sports',
    'technology': 'technology',
  };

  /// Topics GNews has no category for; searched by localized keyword.
  static const Map<String, Map<String, String>> _searchTopics = {
    'crypto': {'en': 'crypto', 'ar': 'عملات رقمية'},
    'gaming': {'en': 'gaming', 'ar': 'ألعاب الفيديو'},
    'politics': {'en': 'politics', 'ar': 'سياسة'},
  };

  /// Top headlines in the current app language.
  Future<List<ArticleModel>> topHeadlines() {
    final lang = AppStrings.lang;
    if (isDemoMode) return DemoData.headlines(lang: lang);
    return _fetch('/top-headlines', {'lang': lang, 'max': '10'});
  }

  /// One topic feed. Only ONE request fires per call; the old code
  /// built every category's request up front (10 calls per screen).
  Future<List<ArticleModel>> forCategory(String id) {
    final lang = AppStrings.lang;
    final category = _gnewsCategories[id];
    if (category != null) {
      if (isDemoMode) return DemoData.headlines(lang: lang, category: id);
      return _fetch('/top-headlines', {
        'category': category,
        'lang': lang,
        'max': '10',
      });
    }
    final q = _searchTopics[id]?[lang] ?? _searchTopics[id]?['en'] ?? id;
    return search(q);
  }

  /// Full-text search (/api/v4/search) in the current app language.
  Future<List<ArticleModel>> search(String query) {
    final q = query.trim();
    if (q.isEmpty) return Future.value(const []);
    final lang = AppStrings.lang;
    if (isDemoMode) return DemoData.search(q, lang: lang);
    return _fetch('/search', {'q': q, 'lang': lang, 'max': '10'});
  }

  Future<List<ArticleModel>> _fetch(
    String path,
    Map<String, String> params,
  ) async {
    try {
      final response = await _dio.get(
        '$_baseUrl$path',
        queryParameters: params,
        options: Options(headers: {'X-Api-Key': _apiKey}),
      );
      return parseArticles(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw NewsApiException(_friendlyError(e));
    } catch (_) {
      throw NewsApiException('Something went wrong while loading the news.');
    }
  }

  /// Shared parser, also covered by unit tests.
  static List<ArticleModel> parseArticles(Map<String, dynamic> json) {
    final list = (json['articles'] as List?) ?? const [];
    return list
        .whereType<Map<String, dynamic>>()
        .map(ArticleModel.fromJson)
        .toList();
  }

  static String _friendlyError(DioException e) {
    final status = e.response?.statusCode;
    final data = e.response?.data;
    final message = data is Map ? (data['message'] as String? ?? '') : '';
    if (status == 429 || message.toLowerCase().contains('rate limit')) {
      return 'Daily GNews limit reached. Free keys allow 100 requests '
          'per day, so try again tomorrow.';
    }
    if (status == 401 || status == 403) {
      return 'The GNews key was rejected. Check GNEWS_API_KEY in your '
          '.env and that the key is active.';
    }
    if (e.type == DioExceptionType.connectionError ||
        e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return 'No internet connection. Check your network and try again.';
    }
    return 'The news service is unavailable right now. Try again later.';
  }
}
