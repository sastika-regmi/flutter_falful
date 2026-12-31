/// Shared formatting helpers used across features.
class AppFormatters {
  AppFormatters._();

  /// Formats a monetary amount (e.g. NPR).
  static String formatCurrency(double amount) {
    return '${amount.toStringAsFixed(2)}';
  }

  /// Formats a [DateTime] as YYYY-MM-DD.
  static String formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }

  /// Capitalises the first letter of [text].
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return '${text[0].toUpperCase()}${text.substring(1)}';
  }
}
