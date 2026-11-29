import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// EN/AR UI strings and the app-wide locale (persisted on device).
class AppStrings {
  AppStrings._();

  static const String _prefsKey = 'app_lang';

  static final ValueNotifier<Locale> locale = ValueNotifier(const Locale('en'));

  static String get lang => locale.value.languageCode;
  static bool get isArabic => lang == 'ar';

  static Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_prefsKey);
    if (saved == 'ar' || saved == 'en') {
      locale.value = Locale(saved!);
    }
  }

  static Future<void> toggle() async {
    locale.value = isArabic ? const Locale('en') : const Locale('ar');
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, lang);
  }

  static String t(String key) =>
      _values[lang]?[key] ?? _values['en']?[key] ?? key;

  static const Map<String, Map<String, String>> _values = {
    'en': {
      'discover': 'Discover',
      'discoverSub': 'Top stories from trusted sources',
      'searchHint': 'Search topics, sources…',
      'topHeadlines': 'Top headlines',
      'categories': 'Categories',
      'categoriesSub': 'News by topic',
      'saved': 'Saved articles',
      'savedSub': 'Stories you kept for later',
      'noSaved': 'No saved articles yet',
      'readMore': 'Read more',
      'readFull': 'Read the full article',
      'retry': 'Try again',
      'loadFailed': 'Could not load the news',
      'noArticles': 'No articles right now',
      'noArticlesSub': 'Try another topic or check back later',
      'demoData': 'Demo data',
      'searchPrompt': 'Search any topic or source',
      'noResults': 'Nothing found. Try another word or a broader topic.',
      'splashTagline': 'Breaking news and analysis, by topic',
      'brandTagline':
          'Global affairs, tech, sports, entertainment and finance, updated throughout the day.',
      'addedSaved': 'Saved to your articles',
      'removedSaved': 'Removed from saved',
      'couldNotOpen': 'Could not open the article link',
      'cat_business': 'Business',
      'cat_crypto': 'Crypto',
      'cat_entertainment': 'Entertainment',
      'cat_gaming': 'Gaming',
      'cat_health': 'Health',
      'cat_lifestyle': 'Life-Style',
      'cat_politics': 'Politics',
      'cat_science': 'Science',
      'cat_sports': 'Sports',
      'cat_technology': 'Technology',
      'catdesc_business':
          'Markets, companies and the economy, from stock moves to the deals shaping the week.',
      'catdesc_crypto':
          'Bitcoin, Ethereum and the wider digital-asset market, with the moves that matter.',
      'catdesc_entertainment':
          'Film, music and television: new releases, reviews and the stories behind them.',
      'catdesc_gaming':
          'New releases, esports results and updates from the studios you follow.',
      'catdesc_health': 'Research, wellness and medical news, explained clearly.',
      'catdesc_lifestyle':
          'Fashion, travel, food and everyday ideas worth your time.',
      'catdesc_politics':
          'Government decisions and elections, with the context behind them.',
      'catdesc_science': 'Space, climate and new research, reported plainly.',
      'catdesc_sports':
          'Scores, transfers and results from the leagues you follow.',
      'catdesc_technology':
          'Startups, gadgets and software, and what they change.',
    },
    'ar': {
      'discover': 'اكتشف',
      'discoverSub': 'أهم الأخبار من مصادر موثوقة',
      'searchHint': 'ابحث في المواضيع والمصادر…',
      'topHeadlines': 'أهم العناوين',
      'categories': 'الأقسام',
      'categoriesSub': 'الأخبار حسب الموضوع',
      'saved': 'المقالات المحفوظة',
      'savedSub': 'أخبار احتفظت بها لوقت لاحق',
      'noSaved': 'لا توجد مقالات محفوظة بعد',
      'readMore': 'اقرأ المزيد',
      'readFull': 'اقرأ المقال كاملاً',
      'retry': 'حاول مرة أخرى',
      'loadFailed': 'تعذر تحميل الأخبار',
      'noArticles': 'لا توجد مقالات حالياً',
      'noArticlesSub': 'جرّب موضوعاً آخر أو عد لاحقاً',
      'demoData': 'بيانات تجريبية',
      'searchPrompt': 'ابحث عن أي موضوع أو مصدر',
      'noResults': 'لا توجد نتائج. جرّب كلمة أخرى أو موضوعاً أوسع.',
      'splashTagline': 'أخبار عاجلة وتحليلات حسب اهتمامك',
      'brandTagline':
          'شؤون عالمية وتكنولوجيا ورياضة وترفيه واقتصاد، محدثة على مدار اليوم.',
      'addedSaved': 'تم الحفظ في مقالاتك',
      'removedSaved': 'تمت الإزالة من المحفوظات',
      'couldNotOpen': 'تعذر فتح رابط المقال',
      'cat_business': 'أعمال',
      'cat_crypto': 'عملات رقمية',
      'cat_entertainment': 'ترفيه',
      'cat_gaming': 'ألعاب',
      'cat_health': 'صحة',
      'cat_lifestyle': 'لايف ستايل',
      'cat_politics': 'سياسة',
      'cat_science': 'علوم',
      'cat_sports': 'رياضة',
      'cat_technology': 'تكنولوجيا',
      'catdesc_business':
          'الأسواق والشركات والاقتصاد، من تحركات الأسهم إلى صفقات الأسبوع.',
      'catdesc_crypto':
          'بيتكوين وإيثيريوم وسوق الأصول الرقمية، مع أهم التحركات.',
      'catdesc_entertainment':
          'سينما وموسيقى وتلفزيون: إصدارات جديدة ومراجعات وقصص الكواليس.',
      'catdesc_gaming':
          'إصدارات الألعاب الجديدة ونتائج الرياضات الإلكترونية وتحديثات الاستوديوهات.',
      'catdesc_health': 'أبحاث وصحة وأخبار طبية، مشروحة بوضوح.',
      'catdesc_lifestyle':
          'موضة وسفر وطعام وأفكار يومية تستحق وقتك.',
      'catdesc_politics':
          'قرارات الحكومات والانتخابات، مع السياق الكامل.',
      'catdesc_science': 'الفضاء والمناخ والأبحاث الجديدة، ببساطة.',
      'catdesc_sports':
          'النتائج والانتقالات وأخبار الدوريات التي تتابعها.',
      'catdesc_technology':
          'شركات ناشئة وأجهزة وبرمجيات، وما تغيره في حياتنا.',
    },
  };
}
