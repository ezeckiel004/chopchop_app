import 'package:intl/intl.dart';

class Formatters {
  static String formatFCFA(double amount) {
    final formatted = amount.toInt().toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]} ',
    );
    return '$formatted FCFA';
  }

  static String formatCurrency(double amount) {
    return formatFCFA(amount);
  }

  static String formatDate(DateTime date) {
    try {
      return DateFormat('dd MMM yyyy', 'fr_FR').format(date);
    } catch (_) {
      try {
        return DateFormat('dd MMM yyyy', 'fr').format(date);
      } catch (_) {
        return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
      }
    }
  }

  static String formatTime(DateTime date) {
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  static String formatDateTime(DateTime date) {
    return '${formatDate(date)} à ${formatTime(date)}';
  }
}

typedef AppFormatters = Formatters;
