import 'package:tap_news/models/category_model.dart';

/// The 10 topic tiles. Ids map to GNews categories or search topics
/// (see NewsService).
List<CategoryModel> categories = const [
  CategoryModel(id: 'business', categoryImage: 'assets/category/business.jpg'),
  CategoryModel(id: 'crypto', categoryImage: 'assets/category/crypto.jpg'),
  CategoryModel(
      id: 'entertainment', categoryImage: 'assets/category/entertainment.jpg'),
  CategoryModel(id: 'gaming', categoryImage: 'assets/category/gaming.jpg'),
  CategoryModel(id: 'health', categoryImage: 'assets/category/health.jpg'),
  CategoryModel(id: 'lifestyle', categoryImage: 'assets/category/lifestyle.jpg'),
  CategoryModel(id: 'politics', categoryImage: 'assets/category/politics.jpg'),
  CategoryModel(id: 'science', categoryImage: 'assets/category/science.jpg'),
  CategoryModel(id: 'sports', categoryImage: 'assets/category/sports.jpg'),
  CategoryModel(
      id: 'technology', categoryImage: 'assets/category/technology.jpg'),
];
