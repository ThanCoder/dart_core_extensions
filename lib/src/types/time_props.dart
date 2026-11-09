// ignore_for_file: public_member_api_docs

class TimePros {
  final bool use24Hour;
  final bool showSeconds;
  final bool padZero;
  final String timePadding;

  const TimePros({
    this.use24Hour = false,
    this.showSeconds = false,
    this.padZero = true,
    this.timePadding = ':',
  });

  TimePros copyWith({
    bool? use24Hour,
    bool? showSeconds,
    bool? padZero,
    String? timePadding,
  }) {
    return TimePros(
      use24Hour: use24Hour ?? this.use24Hour,
      showSeconds: showSeconds ?? this.showSeconds,
      padZero: padZero ?? this.padZero,
      timePadding: timePadding ?? this.timePadding,
    );
  }
}

class TimeAgoPros {
  final String justNow;
  final String secondsAgo;
  final String minutesAgo;
  final String hoursAgo;
  final String daysAgo;
  final String yesterday;

  const TimeAgoPros({
    this.justNow = 'just now',
    this.secondsAgo = 's ago',
    this.minutesAgo = 'm ago',
    this.hoursAgo = 'h ago',
    this.daysAgo = 'd ago',
    this.yesterday = 'yesterday',
  });

  TimeAgoPros copyWith({
    String? justNow,
    String? secondsAgo,
    String? minutesAgo,
    String? hoursAgo,
    String? daysAgo,
    String? yesterday,
  }) {
    return TimeAgoPros(
      justNow: justNow ?? this.justNow,
      secondsAgo: secondsAgo ?? this.secondsAgo,
      minutesAgo: minutesAgo ?? this.minutesAgo,
      hoursAgo: hoursAgo ?? this.hoursAgo,
      daysAgo: daysAgo ?? this.daysAgo,
      yesterday: yesterday ?? this.yesterday,
    );
  }
}
