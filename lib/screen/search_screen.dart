import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tap_news/l10n/app_strings.dart';
import 'package:tap_news/models/article_model.dart';
import 'package:tap_news/services/news_service.dart';
import 'package:tap_news/theme/app_theme.dart';
import 'package:tap_news/widget/news_card.dart';
import 'package:tap_news/widget/states.dart';

/// Live search over NewsAPI (/v2/everything), or over the bundled
/// demo data when the app runs without a key.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounce;

  List<ArticleModel> _results = [];
  bool _loading = false;
  bool _searched = false;
  String? _error;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String query) {
    _debounce?.cancel();
    _debounce =
        Timer(const Duration(milliseconds: 400), () => _search(query));
  }

  Future<void> _search(String query) async {
    if (query.trim().isEmpty) {
      setState(() {
        _results = [];
        _searched = false;
        _error = null;
        _loading = false;
      });
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
      _searched = true;
    });
    try {
      final results = await NewsService().search(query);
      if (!mounted) return;
      setState(() {
        _results = results;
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

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _controller,
          autofocus: true,
          onChanged: _onChanged,
          textInputAction: TextInputAction.search,
          style: TextStyle(fontSize: 16, color: theme.colorScheme.onSurface),
          cursorColor: theme.colorScheme.primary,
          decoration: InputDecoration(
            hintText: AppStrings.t('searchHint'),
            hintStyle: TextStyle(color: muted),
            border: InputBorder.none,
          ),
        ),
        actions: [
          if (_controller.text.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: () {
                _controller.clear();
                _onChanged('');
                setState(() {});
              },
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: _buildBody(muted),
      ),
    );
  }

  Widget _buildBody(Color muted) {
    if (_loading) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      return ListView.separated(
        padding: const EdgeInsets.only(top: 20),
        itemCount: 3,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (_, __) => Shimmer.fromColors(
          baseColor: isDark ? AppColors.darkRaised : AppColors.raised,
          highlightColor: isDark ? AppColors.darkSurface : AppColors.surface,
          child: Container(
            height: 140,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      );
    }
    if (_error != null) {
      return ListView(
        children: [
          NewsErrorState(message: _error!, onRetry: () => _search(_controller.text)),
        ],
      );
    }
    if (!_searched) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search, size: 36, color: muted),
            const SizedBox(height: 12),
            Text(
              AppStrings.t('searchPrompt'),
              style: TextStyle(fontSize: 14, color: muted),
            ),
          ],
        ),
      );
    }
    if (_results.isEmpty) {
      return ListView(
        children: [
          NewsEmptyState(message: AppStrings.t('noResults')),
        ],
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 20),
      itemCount: _results.length,
      separatorBuilder: (_, __) => const Divider(height: 32, thickness: 1),
      itemBuilder: (context, index) => NewsCard(article: _results[index]),
    );
  }
}
