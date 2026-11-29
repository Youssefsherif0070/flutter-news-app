/// A news topic tile. Names and descriptions are localized via
/// AppStrings keys ('cat_${id}' / 'catdesc_${id}').
class CategoryModel {
  final String id;
  final String categoryImage;

  const CategoryModel({required this.id, required this.categoryImage});
}
