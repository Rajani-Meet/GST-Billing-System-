import 'package:intl/intl.dart';

class CurrencyFormatter {
  static String formatINR(double amount) {
    if (amount < 0) return '₹0.00';
    final formatter = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 2);
    return formatter.format(amount);
  }
}
