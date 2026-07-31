/// format Time
extension DurationAutoTimeLableExtension on Duration {
  /// ### Format Time Lable
  ///
  ///`10h 10m 10s`
  String formatTimeLable({
    String hourLabel = 'h',
    String minuteLabel = 'm',
    String secondLabel = 's',
    String millisecondLabel = 'ms',
  }) {
    final parts = <String>[];

    if (inHours > 0) {
      parts.add('$inHours$hourLabel');
    }

    final minutes = inMinutes.remainder(60);
    if (minutes > 0) {
      parts.add('$minutes$minuteLabel');
    }

    final seconds = inSeconds.remainder(60);
    if (seconds > 0) {
      parts.add('$seconds$secondLabel');
    }

    // only show ms when under 1 second
    if (parts.isEmpty && inMilliseconds > 0) {
      parts.add('$inMilliseconds$millisecondLabel');
    }

    return parts.join(' ');
  }

  /// ### Format Clock Label
  ///
  /// `10:10:10`
  String formatClockLabel() {
    final h = inHours;
    final m = inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = inSeconds.remainder(60).toString().padLeft(2, '0');

    if (h > 0) {
      return '$h:$m:$s';
    }

    return '$m:$s';
  }
}
