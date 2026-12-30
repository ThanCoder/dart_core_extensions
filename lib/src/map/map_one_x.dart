/// map one x
extension MapOneX on Map<String, dynamic> {
  /// get `list<T>`
  List<T> listOr<T>(String key, [List<T>? def]) {
    final val = this[key];
    if (val is List<T>) {
      return val;
    }
    return def ?? [];
  }

  /// get Map
  Map<String, dynamic> mapOr(String key, [Map<String, dynamic>? def]) {
    final val = this[key];
    if (val is Map<String, dynamic>) {
      return val;
    }
    return def ?? {};
  }

  /// get string
  String stringOr(String key, [String def = '']) {
    final val = this[key];
    if (val is String) {
      return val;
    }
    return def;
  }

  /// get int
  int intOr(String key, [int def = 0]) {
    final val = this[key];
    if (val is int) {
      return val;
    }
    return def;
  }

  /// get double
  double doubleOr(String key, [double def = 0.0]) {
    final val = this[key];
    if (val is double) {
      return val;
    }
    return def;
  }

  /// get bool
  bool boolOr(String key, [bool def = false]) {
    final val = this[key];
    if (val is bool) {
      return val;
    }
    return def;
  }
}
