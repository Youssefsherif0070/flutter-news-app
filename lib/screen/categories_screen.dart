import 'package:flutter/material.dart';
import 'package:tap_news/data/data.dart';
import 'package:tap_news/l10n/app_strings.dart';
import 'package:tap_news/screen/category_screen.dart';
import 'package:tap_news/widget/category_card.dart';
import 'package:tap_news/widget/section_title.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 24, right: 20, left: 20),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: SectionTitle(
                  title: AppStrings.t('categories'),
                  subtitle: AppStrings.t('categoriesSub'),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
              SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return CategoryScreen(
                              categoryId: categories[index].id,
                            );
                          },
                        ),
                      );
                    },
                    child: CategoryCard(category: categories[index]),
                  ),
                  childCount: categories.length,
                ),
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  crossAxisCount: 2,
                  childAspectRatio: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
