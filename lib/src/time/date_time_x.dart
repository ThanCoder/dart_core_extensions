import 'package:dart_core_extensions/dart_core_extensions.dart';
import 'package:dart_core_extensions/src/types/time_props.dart';

///date extra
extension DateTimeX on DateTime {
  /// this year
  bool get thisYear {
    final n = DateTime.now();
    return n.year == year;
  }

  /// this month
  bool get thisMonth {
    final n = DateTime.now();
    return n.year == year && n.month == month;
  }

  /// today
  bool get today {
    final n = DateTime.now();
    return n.year == year && n.month == month && n.day == day;
  }

  /// yesterday
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }

  /// format data
  /// now
  /// 10s
  /// 5m
  /// 2h
  /// 3 days ago
  ///
  /// 07:22 AM:05/11/2026
  String formatDate({
    String datePadding = '/',
    bool showTime = false,
    TimePros timePros = const TimePros(),
    TimeAgoPros timeAgoPros = const TimeAgoPros(),
  }) {
    final n = DateTime.now().difference(this);
    if (today || thisMonth && n.inDays <= 3) {
      return toTimeAgo(
        daysAgo: timeAgoPros.daysAgo,
        hoursAgo: timeAgoPros.hoursAgo,
        justNow: timeAgoPros.justNow,
        minutesAgo: timeAgoPros.minutesAgo,
        secondsAgo: timeAgoPros.secondsAgo,
        yesterday: timeAgoPros.yesterday,
      );
    }
    final str = StringBuffer();
    if (showTime) {
      str.write(
        '${formatTime(use24Hour: timePros.use24Hour, padZero: timePros.padZero, showSeconds: timePros.showSeconds, timePadding: timePros.timePadding)}:',
      );
    }
    str.write(
      '${day.padLeft(2, '0')}$datePadding${month.padLeft(2, '0')}$datePadding${year.padLeft(2, '0')}',
    );

    return str.toString();
  }
}
