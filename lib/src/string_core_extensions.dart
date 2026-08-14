// ignore_for_file: public_member_api_docs
extension StringCoreExtensions on String {
  /// empty of default
  String emptyOr(String def) {
    if (isEmpty) return def;
    return this;
  }

  String get normalizeSlash {
    return replaceAll('\\', '/').replaceAll(RegExp(r'/+'), '/');
  }

  String get removeTrailingSlash {
    if (length > 1 && endsWith('/')) {
      return substring(0, length - 1);
    }

    return this;
  }

  String get cleanedPath => normalizeSlash.removeTrailingSlash;

  /// Only Name and without .ext
  String get onlyName => getName(withExt: false);

  /// Only Name
  String get nameWithoutExtension => getName(withExt: false);

  String getName({bool withExt = true}) {
    final name = cleanedPath.split('/').last;

    if (!withExt) {
      final index = name.lastIndexOf('.');

      if (index <= 0) {
        return name;
      }

      return name.substring(0, index);
    }

    return name;
  }

  /// `photo.png` -> `png`
  String get extName {
    final list = split('.');
    if (list.isEmpty) return this;
    return list.last;
  }

  String get fileNameWithoutExtension {
    final index = lastIndexOf('.');

    return index == -1 ? this : substring(0, index);
  }

  /// `photo.png` -> `png`
  String get extension {
    final index = lastIndexOf('.');

    if (index == -1) return '';

    return substring(index + 1);
  }

  /// `userName` -> `user_name`
  String get snakeCase {
    return replaceAllMapped(
      RegExp(r'[A-Z]'),
      (m) => '_${m.group(0)!.toLowerCase()}',
    );
  }

  /// `"Hello world".truncate(5)` -> `Hello...`
  String truncate(int length, {String suffix = '...'}) {
    if (this.length <= length) return this;

    return substring(0, length) + suffix;
  }

  bool containsIgnoreCase(String value) {
    return toLowerCase().contains(value.toLowerCase());
  }

  int get wordCount {
    if (trim().isEmpty) return 0;

    return trim().split(RegExp(r'\s+')).length;
  }

  String safeSubstring(int start, [int? end]) {
    if (start >= length) return '';

    final safeEnd = end == null || end > length ? length : end;

    return substring(start, safeEnd);
  }

  String get removeWhitespace => replaceAll(RegExp(r'\s+'), '');

  bool get isBlank => trim().isEmpty;

  bool get isNotBlank => trim().isNotEmpty;

  String get capitalize {
    final value = trim();

    if (value.isEmpty) return value;

    return value[0].toUpperCase() + value.substring(1);
  }

  String get reversed => split('').reversed.join();

  String get toCaptalize => capitalize;

  String get lower => toLowerCase();

  String get upper => toUpperCase();

  String toCaptalizeWords({String splitKey = ' '}) {
    if (trim().isEmpty) return this;
    List<String> words = split(
      splitKey,
    ).where((e) => e.isNotEmpty).map((e) => e.toCaptalize).toList();
    return words.join(splitKey);
  }
}
