import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:tap_news/l10n/app_strings.dart';
import 'package:tap_news/models/article_model.dart';
import 'package:tap_news/theme/app_theme.dart';
import 'package:tap_news/utils/date_format.dart';
import 'package:tap_news/widget/heart_button.dart';
import 'package:url_launcher/url_launcher.dart';

/// Full article page: photo, source, title, summary and a link to the
/// original story. This is what "Read more" opens.
class ArticleScreen extends StatelessWidget {
  const ArticleScreen({super.key, required this.article});

  final ArticleModel article;

  Future<void> _openOriginal(BuildContext context) async {
    final uri = Uri.tryParse(article.url);
    if (uri == null) return;
    final opened =
        await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppStrings.t('couldNotOpen'))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final muted = isDark ? AppColors.darkTextMuted : AppColors.textMuted;
    final secondary =
        isDark ? AppColors.darkTextSecondary : AppColors.textSecondary;
    final date = formatArticleDate(article.publishedAt, lang: AppStrings.lang);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          article.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [HeartButton(article: article)],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (article.urlToImage.isNotEmpty)
              CachedNetworkImage(
                imageUrl: article.urlToImage,
                width: double.infinity,
                height: 220,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  height: 220,
                  color: isDark ? AppColors.darkRaised : AppColors.raised,
                ),
                errorWidget: (context, url, error) => Container(
                  height: 220,
                  color: isDark ? AppColors.darkRaised : AppColors.raised,
                  child: Icon(Icons.image_not_supported_outlined,
                      color: muted),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    date.isEmpty
                        ? article.name
                        : '${article.name} · $date',
                    style: TextStyle(fontSize: 13, color: muted),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    article.title,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  if (article.description.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Text(
                      article.description,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.6,
                        color: secondary,
                      ),
                    ),
                  ],
                  if (article.content.isNotEmpty &&
                      article.content != article.description) ...[
                    const SizedBox(height: 12),
                    Text(
                      article.content,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.6,
                        color: secondary,
                      ),
                    ),
                  ],
                  if (article.url.isNotEmpty) ...[
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton.icon(
                        onPressed: () => _openOriginal(context),
                        icon: const Icon(Icons.open_in_new, size: 18),
                        label: Text(
                          AppStrings.t('readFull'),
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: theme.colorScheme.primary,
                          foregroundColor:
                              isDark ? AppColors.textPrimary : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
