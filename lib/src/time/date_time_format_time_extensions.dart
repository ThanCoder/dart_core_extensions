import 'package:dart_core_extensions/src/types/age_detail.dart';

/// DateTime special class
extension DateTimeFormatTimeExtensions on DateTime {
  /// format 24
  String get time24 => formatTime(use24Hour: true);

  /// format 12
  String get time12 => formatTime(use24Hour: false);

  /// format seconds
  String get timeWithSeconds => formatTime(showSeconds: true);

  /// format time
  ///
  /// Example:
  /// 24h => 18:30
  ///
  /// 12h => 06:30 PM
  ///
  /// seconds => 18:30:20
  String formatTime({
    bool use24Hour = false,
    bool showSeconds = false,
    bool padZero = true,
    String timePadding = ':',
  }) {
    final h = use24Hour ? hour : (hour % 12 == 0 ? 12 : hour % 12);

    String two(int value) {
      return padZero ? value.toString().padLeft(2, '0') : '$value';
    }

    final buffer = StringBuffer()
      ..write(two(h))
      ..write(timePadding)
      ..write(two(minute));

    if (showSeconds) {
      buffer
        ..write(timePadding)
        ..write(two(second));
    }

    if (!use24Hour) {
      buffer.write(hour >= 12 ? ' PM' : ' AM');
    }

    return buffer.toString();
  }

  /// Calculate current age
  ///
  /// Example:
  ///
  /// birth: 1997-01-01
  /// return: 29
  int calculateAge() {
    final today = DateTime.now();

    var age = today.year - year;

    if (today.month < month || (today.month == month && today.day < day)) {
      age--;
    }

    return age < 0 ? 0 : age;
  }

  /// Calculate detailed age
  ///
  /// Return:
  /// years, months, weeks, days
  AgeDetail calculateDetailedAge() {
    final today = DateTime.now();

    if (isAfter(today)) {
      return AgeDetail.empty();
    }

    var years = today.year - year;
    var months = today.month - month;
    var days = today.day - day;

    if (days < 0) {
      final previousMonth = DateTime(today.year, today.month, 0);

      days += previousMonth.day;
      months--;
    }

    if (months < 0) {
      months += 12;
      years--;
    }

    final weeks = days ~/ 7;
    final remainingDays = days % 7;

    return AgeDetail(
      years: years,
      months: months,
      weeks: weeks,
      days: remainingDays,
    );
  }

  /// Human readable age label
  ///
  /// Example:
  /// 29 years, 2 months, 1 week, 3 days
  String toDetailedAgeLabel() {
    final age = calculateDetailedAge();

    String format(int value, String unit) {
      return value == 1 ? '$value $unit' : '$value ${unit}s';
    }

    final parts = <String>[];

    if (age.years > 0) {
      parts.add(format(age.years, 'year'));
    }

    if (age.months > 0) {
      parts.add(format(age.months, 'month'));
    }

    if (age.weeks > 0) {
      parts.add(format(age.weeks, 'week'));
    }

    if (age.days > 0) {
      parts.add(format(age.days, 'day'));
    }

    return parts.isEmpty ? '0 days' : parts.join(', ');
  }
}
