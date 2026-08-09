// ignore_for_file: public_member_api_docs

import 'dart:io';

import 'package:dart_core_extensions/src/double_size_label_extension.dart';

extension FileSizeLabelExtension on File {
  /// `[size]` `['byte', 'KB', 'MB', 'GB', 'TB']`
  String fileSizeLabel({int asFixed = 2}) {
    return statSync().size.toDouble().fileSizeLabel(asFixed: asFixed);
  }

  /// `[size]` `['byte', 'KB', 'MB', 'GB', 'TB']`
  String toFileSizeLabel({int asFixed = 2}) {
    return statSync().size.toDouble().fileSizeLabel(asFixed: asFixed);
  }
}
