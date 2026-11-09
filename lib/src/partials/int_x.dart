import 'package:dart_core_extensions/dart_core_extensions.dart';

// ignore: public_member_api_docs
extension IntX on int {
  /// int or
  int zeroOr(int def) {
    if (this == 0) return def;
    return this;
  }

  /// Pads this string on the left if it is shorter than [width].
  ///
  /// Returns a new string that prepends [padding] onto this string
  /// one time for each position the length is less than [width].
  ///
  String padLeft(int width, [String padding = ' ']) {
    return toString().padLeft(width, padding);
  }

  /// Pads this string on the right if it is shorter than [width].
  ///
  /// Returns a new string that appends [padding] after this string
  /// one time for each position the length is less than [width].
  ///
  String padRight(int width, [String padding = ' ']) {
    return toString().padRight(width, padding);
  }

  /// `[size]` `['byte', 'KB', 'MB', 'GB', 'TB']`
  String fileSizeLabel({int asFixed = 2}) {
    return toDouble().fileSizeLabel(asFixed: asFixed);
  }

  /// `[size]` `['byte', 'KB', 'MB', 'GB', 'TB']`
  String toFileSizeLabel({int asFixed = 2}) {
    return toDouble().fileSizeLabel(asFixed: asFixed);
  }
}
