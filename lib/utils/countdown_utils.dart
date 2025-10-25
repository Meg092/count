import 'package:intl/intl.dart';

class CountdownUtils {
  static String formatDateTime(DateTime dateTime) {
    return DateFormat('yyyy/MM/dd HH:mm:ss').format(dateTime);
  }

  static String formatDate(DateTime dateTime) {
    return DateFormat('yyyy/MM/dd').format(dateTime);
  }

  static DateTime? parseDateTime(String dateTimeStr) {
    try {
      return DateTime.parse(dateTimeStr);
    } catch (e) {
      return null;
    }
  }

  static String calculateCountdownDHMS(DateTime targetTime) {
    final now = DateTime.now();
    final difference = targetTime.difference(now);

    if (difference.isNegative) {
      return 'Ended';
    }

    final days = difference.inDays;
    final hours = difference.inHours % 24;
    final minutes = difference.inMinutes % 60;
    final seconds = difference.inSeconds % 60;

    return '${days}D ${hours}H ${minutes}M ${seconds}S';
  }

  static String calculateCountdownYMD(DateTime targetTime) {
    final now = DateTime.now();

    if (targetTime.isBefore(now)) {
      return 'Ended';
    }

    int years = targetTime.year - now.year;
    int months = targetTime.month - now.month;
    int days = targetTime.day - now.day;

    if (days < 0) {
      months -= 1;
      final lastMonth = DateTime(targetTime.year, targetTime.month, 0);
      days += lastMonth.day;
    }

    if (months < 0) {
      years -= 1;
      months += 12;
    }

    final difference = targetTime.difference(now);
    final hours = difference.inHours % 24;
    final minutes = difference.inMinutes % 60;
    final seconds = difference.inSeconds % 60;

    final parts = <String>[];
    if (years > 0) parts.add('${years}Y');
    if (months > 0) parts.add('${months}M');
    if (days > 0) parts.add('${days}D');
    if (hours > 0) parts.add('${hours}H');
    if (minutes > 0) parts.add('${minutes}M');
    if (seconds > 0) parts.add('${seconds}S');

    return parts.isEmpty ? 'Today' : parts.join(' ');
  }

  static double calculatePercentage(DateTime startTime, DateTime endTime) {
    final now = DateTime.now();

    if (now.isBefore(startTime)) {
      return 0.0;
    }

    if (now.isAfter(endTime)) {
      return 100.0;
    }

    final totalDuration = endTime.difference(startTime).inMilliseconds;
    final elapsedDuration = now.difference(startTime).inMilliseconds;

    if (totalDuration == 0) return 100.0;

    final percentage = (elapsedDuration / totalDuration) * 100;
    return percentage;
  }

  static String formatPercentage(double percentage) {
    return percentage.toStringAsFixed(4) + '%';
  }

  static String? validateTitle(String? title) {
    if (title == null || title.trim().isEmpty) {
      return 'Please enter event title';
    }
    if (title.trim().length > 30) {
      return 'Title length cannot exceed 30 characters';
    }
    return null;
  }

  static String? validateCountdownTime(DateTime? eventTime) {
    if (eventTime == null) {
      return 'Please select event time';
    }
    if (eventTime.isBefore(DateTime.now())) {
      return 'Event time must be later than current time';
    }
    return null;
  }

  static String? validatePercentageTime(
    DateTime? startTime,
    DateTime? endTime,
  ) {
    if (startTime == null) {
      return 'Please select start time';
    }
    if (endTime == null) {
      return 'Please select end time';
    }
    if (endTime.isBefore(startTime)) {
      return 'End time must be later than start time';
    }
    if (endTime.isBefore(DateTime.now())) {
      return 'End time must be later than current time';
    }
    return null;
  }

  static String getDisplayUnitString(int index) {
    return index == 0 ? 'year_month_day' : 'days_hours_minutes_seconds';
  }

  static String calculateCountdownByUnit(
    DateTime targetTime,
    String displayUnit,
  ) {
    if (displayUnit == 'year_month_day') {
      return calculateCountdownYMD(targetTime);
    } else {
      return calculateCountdownDHMS(targetTime);
    }
  }
}
