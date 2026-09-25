import 'package:dart_core_extensions/dart_core_extensions.dart';

// ignore: public_member_api_docs
extension IntX on int {
  /// int or
  int zeroOr(int def) {
    if (this == 0) return def;
    return this;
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
