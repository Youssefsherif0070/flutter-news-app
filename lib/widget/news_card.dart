import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:tap_news/l10n/app_strings.dart';
import 'package:tap_news/models/article_model.dart';
import 'package:tap_news/screen/article_screen.dart';
import 'package:tap_news/theme/app_theme.dart';
import 'package:tap_news/utils/date_format.dart';
import 'package:tap_news/widget/heart_button.dart';

class NewsCard extends StatelessWidget {
  const NewsCard({super.key, required this.article});

  final ArticleModel article;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final muted = isDark ? AppColors.darkTextMuted : AppColors.textMuted;
    final date = formatArticleDate(article.publishedAt, lang: AppStrings.lang);
    final sourceLine = date.isEmpty ? article.name : '${article.name} · $date';

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ArticleScreen(article: article),
        ),
      ),
      child: SizedBox(
        width: double.infinity,
        height: 140,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl: article.urlToImage,
                width: 140,
                height: 140,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  width: 140,
                  height: 140,
                  color: isDark ? AppColors.darkRaised : AppColors.raised,
                ),
                errorWidget: (context, url, error) => Container(
                  width: 140,
                  height: 140,
                  color: isDark ? AppColors.darkRaised : AppColors.raised,
                  child: Icon(Icons.image_not_supported_outlined,
                      color: muted),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sourceLine,
                    style: TextStyle(fontSize: 12, color: muted),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Expanded(
                    child: Text(
                      article.title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        height: 1.35,
                        color: theme.colorScheme.onSurface,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        height: 36,
                        child: ElevatedButton(
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ArticleScreen(article: article),
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            backgroundColor: isDark
                                ? AppColors.darkRaised
                                : AppColors.textPrimary,
                            foregroundColor: isDark
                                ? AppColors.darkTextPrimary
                                : Colors.white,
                          ),
                          child: Text(
                            AppStrings.t('readMore'),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      HeartButton(article: article),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
