// path_buf.dart

// ignore_for_file: public_member_api_docs

import 'dart:io';

class PathBuf {
  final String value;

  const PathBuf(this.value);

  String get path => value;

  bool get isEmpty => value.isEmpty;

  bool get isAbsolute {
    if (Platform.isWindows) {
      return RegExp(r'^[a-zA-Z]:[\\/]').hasMatch(value) ||
          value.startsWith(r'\\');
    }

    return value.startsWith('/');
  }

  @override
  String toString() => value;

  @override
  bool operator ==(Object other) {
    return other is PathBuf && other.value == value;
  }

  @override
  int get hashCode => value.hashCode;
}
