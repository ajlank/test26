import 'package:intl/intl.dart';

class AppFormatter {
  final NumberFormat _currencyFormatter;

  AppFormatter()
    : _currencyFormatter = NumberFormat.currency(
        locale: 'en_IN',
        symbol: '',
        decimalDigits: 2,
      );

  /// Formats a double value into a comma-separated string (e.g., 1,54,785.35)
  String formatDoubleToCommaString(double value) {
    if (value == 0) return '0';
    final formatted = _currencyFormatter.format(value).trim();

    // Strip off trailing .00 if it's an integer value
    if (formatted.endsWith('.00')) {
      return formatted.substring(0, formatted.length - 3);
    }
    return formatted;
  }
}
