import 'package:flutter/material.dart';
import 'package:tap_news/data/liked_store.dart';
import 'package:tap_news/l10n/app_strings.dart';
import 'package:tap_news/models/article_model.dart';

/// Saves/removes the article in [LikedStore] (persisted on device).
class HeartButton extends StatelessWidget {
  const HeartButton({super.key, required this.article});

  final ArticleModel article;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<ArticleModel>>(
      valueListenable: LikedStore.liked,
      builder: (context, liked, _) {
        final isSaved = LikedStore.isLiked(article);
        return IconButton(
          iconSize: 22,
          icon: Icon(
            isSaved ? Icons.favorite : Icons.favorite_border,
            color: isSaved ? Theme.of(context).colorScheme.primary : null,
          ),
          onPressed: () async {
            final saved = await LikedStore.toggle(article);
            if (!context.mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                duration: const Duration(milliseconds: 800),
                content: Text(
                  saved
                      ? AppStrings.t('addedSaved')
                      : AppStrings.t('removedSaved'),
                  style: const TextStyle(fontSize: 14),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
