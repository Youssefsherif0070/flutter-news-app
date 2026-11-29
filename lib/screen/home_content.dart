import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tap_news/l10n/app_strings.dart';
import 'package:tap_news/models/article_model.dart';
import 'package:tap_news/screen/search_screen.dart';
import 'package:tap_news/services/news_service.dart';
import 'package:tap_news/theme/app_theme.dart';
import 'package:tap_news/widget/colorized_card.dart';
import 'package:tap_news/widget/news_card.dart';
import 'package:tap_news/widget/section_title.dart';
import 'package:tap_news/widget/states.dart';

class HomeContentScreen extends StatefulWidget {
  const HomeContentScreen({super.key});

  @override
  State<HomeContentScreen> createState() => _HomeContentScreenState();
}

class _HomeContentScreenState extends State<HomeContentScreen> {
  List<ArticleModel> articles = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
    // Refetch headlines when the user switches language.
    AppStrings.locale.addListener(_onLanguageChanged);
  }

  @override
  void dispose() {
    AppStrings.locale.removeListener(_onLanguageChanged);
    super.dispose();
  }

  void _onLanguageChanged() => _load();

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final fetched = await NewsService().topHeadlines();
      if (!mounted) return;
      setState(() {
        articles = fetched;
        _loading = false;
      });
    } on NewsApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.message;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final muted = isDark ? AppColors.darkTextMuted : AppColors.textMuted;

    return Padding(
      padding: const EdgeInsets.only(top: 24, right: 20, left: 20),
      child: RefreshIndicator(
        color: theme.colorScheme.primary,
        onRefresh: _load,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            SliverToBoxAdapter(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: SectionTitle(
                      title: AppStrings.t('discover'),
                      subtitle: AppStrings.t('discoverSub'),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Row(
                      children: [
                        if (NewsService.isDemoMode) ...[
                          const DemoBadge(),
                          const SizedBox(width: 8),
                        ],
                        const LanguageToggle(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 20)),
            SliverToBoxAdapter(
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SearchScreen(),
                  ),
                ),
                child: Container(
                  height: 48,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkSurface : AppColors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: theme.colorScheme.onSurface
                          .withValues(alpha: 0.08),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search, size: 20, color: muted),
                      const SizedBox(width: 12),
                      Text(
                        AppStrings.t('searchHint'),
                        style: TextStyle(fontSize: 14, color: muted),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 20)),
            const SliverToBoxAdapter(child: ColorizedCard()),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: _loading
                  ? Shimmer.fromColors(
                      baseColor:
                          isDark ? AppColors.darkRaised : AppColors.raised,
                      highlightColor: isDark
                          ? AppColors.darkSurface
                          : AppColors.surface,
                      child: Container(
                        width: double.infinity,
                        height: 140,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    )
                  : _error != null
                      ? NewsErrorState(message: _error!, onRetry: _load)
                      : articles.isEmpty
                          ? const NewsEmptyState()
                          : Text(
                              AppStrings.t('topHeadlines'),
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: theme.colorScheme.onSurface,
                              ),
                            ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 16)),
            if (!_loading && _error == null)
              SliverList.separated(
                itemBuilder: (context, index) =>
                    NewsCard(article: articles[index]),
                separatorBuilder: (context, index) =>
                    const Divider(height: 32, thickness: 1),
                itemCount: articles.length,
              ),
          ],
        ),
      ),
    );
  }
}
