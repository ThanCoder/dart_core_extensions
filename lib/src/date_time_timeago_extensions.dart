// ignore_for_file: public_member_api_docs

/// format time
extension DateTimeTimeagoExtension on DateTime {
  /// ### Format Date && Time Label
  String formatDateTimeAgo() => formatTimeAgo();

  ///
  /// ### Auto date && time label
  ///
  /// Example:
  /// 
  /// now
  /// 10s
  /// 5m
  /// 2h
  /// 3 days ago
  /// 2 months ago
  ///
  String formatTimeAgo() {
    final now = DateTime.now();
    final difference = now.difference(this);

    // future
    if (difference.isNegative) {
      return toRelativeTime();
    }

    if (difference.inSeconds < 15) {
      return 'now';
    }

    if (difference.inMinutes < 1) {
      return '${difference.inSeconds}s';
    }

    if (difference.inHours < 1) {
      return '${difference.inMinutes}m';
    }

    if (difference.inDays < 1) {
      return '${difference.inHours}h';
    }

    if (difference.inDays < 7) {
      final days = difference.inDays;
      return days == 1 ? '1 day ago' : '$days days ago';
    }

    if (difference.inDays < 30) {
      final weeks = difference.inDays ~/ 7;
      return weeks == 1 ? '1 week' : '$weeks weeks';
    }

    final months = _monthDifference(now);

    if (months < 12) {
      return months == 1 ? '1 month ago' : '$months months ago';
    }

    final years = months ~/ 12;

    return years == 1 ? '1 year ago' : '$years years ago';
  }

  /// Short time ago
  ///
  /// Example:
  /// just now
  /// 10s ago
  /// 5m ago
  /// 2h ago
  /// 3d ago
  ///
  String toTimeAgo({
    String justNow = 'just now',
    String secondsAgo = 's ago',
    String minutesAgo = 'm ago',
    String hoursAgo = 'h ago',
    String daysAgo = 'd ago',
    String yesterday = 'yesterday',
  }) {
    final diff = DateTime.now().difference(this);

    if (diff.isNegative) {
      return toRelativeTime();
    }

    if (diff.inSeconds < 10) {
      return justNow;
    }

    if (diff.inMinutes < 1) {
      return '${diff.inSeconds}$secondsAgo';
    }

    if (diff.inHours < 1) {
      return '${diff.inMinutes}$minutesAgo';
    }

    if (diff.inDays < 1) {
      return '${diff.inHours}$hoursAgo';
    }

    if (diff.inDays == 1) {
      return yesterday;
    }

    return '${diff.inDays}$daysAgo';
  }

  /// Full time ago
  ///
  /// Example:
  /// just now
  /// 10 seconds ago
  /// 5 minutes ago
  ///
  String toTimeAgoFull() {
    final diff = DateTime.now().difference(this);

    if (diff.isNegative) {
      return toRelativeTime();
    }

    if (diff.inSeconds < 5) {
      return 'just now';
    }

    if (diff.inMinutes < 1) {
      return '${diff.inSeconds} seconds ago';
    }

    if (diff.inHours < 1) {
      return '${diff.inMinutes} minutes ago';
    }

    if (diff.inDays < 1) {
      return '${diff.inHours} hours ago';
    }

    if (diff.inDays == 1) {
      return 'yesterday';
    }

    return '${diff.inDays} days ago';
  }

  /// Relative time
  ///
  /// Example:
  /// 5m ago
  /// in 5m
  ///
  String toRelativeTime() {
    final diff = difference(DateTime.now());

    final isPast = diff.isNegative;
    final duration = diff.abs();

    String label;

    if (duration.inSeconds < 60) {
      label = '${duration.inSeconds}s';
    } else if (duration.inMinutes < 60) {
      label = '${duration.inMinutes}m';
    } else if (duration.inHours < 24) {
      label = '${duration.inHours}h';
    } else {
      label = '${duration.inDays}d';
    }

    return isPast ? '$label ago' : 'in $label';
  }

  /// Calculate month difference
  int _monthDifference(DateTime now) {
    var months = (now.year - year) * 12 + now.month - month;

    if (now.day < day) {
      months--;
    }

    return months < 0 ? 0 : months;
  }
}
