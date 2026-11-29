/// Formats an article's publish time for the UI.
/// [lang] is 'en' or 'ar': "3h ago" / "منذ 3 س", "Nov 27" / "27 نوفمبر".
String formatArticleDate(DateTime? date, {String lang = 'en'}) {
  if (date == null) return '';
  final now = DateTime.now();
  final local = date.toLocal();
  final diff = now.difference(local);

  if (diff.inMinutes >= 0 && diff.inMinutes < 1) {
    return lang == 'ar' ? 'الآن' : 'Just now';
  }
  if (diff.inMinutes >= 0 && diff.inMinutes < 60) {
    return lang == 'ar'
        ? 'منذ ${diff.inMinutes} د'
        : '${diff.inMinutes}m ago';
  }
  if (diff.inHours >= 0 && diff.inHours < 24) {
    return lang == 'ar' ? 'منذ ${diff.inHours} س' : '${diff.inHours}h ago';
  }

  const monthsEn = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  const monthsAr = [
    'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
    'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر',
  ];
  if (lang == 'ar') {
    final month = monthsAr[local.month - 1];
    return local.year == now.year
        ? '${local.day} $month'
        : '${local.day} $month ${local.year}';
  }
  final month = monthsEn[local.month - 1];
  return local.year == now.year
      ? '$month ${local.day}'
      : '$month ${local.day}, ${local.year}';
}
