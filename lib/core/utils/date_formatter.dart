import 'package:intl/intl.dart';

class DateFormatter {
  DateFormatter._();

  static String toDisplayDate(DateTime date) {
    return DateFormat('MMM d, yyyy • h:mm a').format(date.toLocal());
  }

  static String toChartLabel(DateTime date) {
    return DateFormat('h a').format(date.toLocal());
  }

  static String toDayLabel(DateTime date) {
    return DateFormat('MMM d').format(date.toLocal());
  }

  static String toRelativeTime(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date.toLocal());
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }

  static String toTimeOnly(DateTime date) {
    return DateFormat('h:mm a').format(date.toLocal());
  }
}
