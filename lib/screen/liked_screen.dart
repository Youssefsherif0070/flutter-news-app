import 'package:flutter/material.dart';
import 'package:tap_news/data/liked_store.dart';
import 'package:tap_news/l10n/app_strings.dart';
import 'package:tap_news/models/article_model.dart';
import 'package:tap_news/theme/app_theme.dart';
import 'package:tap_news/widget/news_card.dart';
import 'package:tap_news/widget/section_title.dart';

class LikedScreen extends StatelessWidget {
  const LikedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 24, right: 20, left: 20),
          child: ValueListenableBuilder<List<ArticleModel>>(
            valueListenable: LikedStore.liked,
            builder: (context, articles, _) {
              return CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: SectionTitle(
                      title: AppStrings.t('saved'),
                      subtitle: AppStrings.t('savedSub'),
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                  articles.isEmpty
                      ? SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 48),
                            child: Center(
                              child: Text(
                                AppStrings.t('noSaved'),
                                style: TextStyle(
                                  fontSize: 15,
                                  color: isDark
                                      ? AppColors.darkTextSecondary
                                      : AppColors.textSecondary,
                                ),
                              ),
                            ),
                          ),
                        )
                      : SliverList.separated(
                          itemBuilder: (context, index) =>
                              NewsCard(article: articles[index]),
                          separatorBuilder: (context, index) =>
                              const Divider(height: 32, thickness: 1),
                          itemCount: articles.length,
                        ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
