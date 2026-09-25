/// map extensions
extension MapCoreExtensions on Map<String, dynamic> {
  /// ### Get String
  String getString(List<String> keys, {String def = ''}) =>
      get<String>(keys, def: def);

  /// ### Get Int
  int getInt(List<String> keys, {int def = 0}) => get<int>(keys, def: def);

  /// ### Get Double
  double getDouble(List<String> keys, {double def = 0}) =>
      get<double>(keys, def: def);

  /// ### Get Bool
  bool getBool(List<String> keys, {bool def = false}) =>
      get<bool>(keys, def: def);

  /// get map
  Map<String, dynamic> getMap(
    String key, [
    Map<String, dynamic> def = const {},
  ]) {
    return get<Map<String, dynamic>>([key], def: def);
  }

  /// ### Get Type
  T get<T>(List<String> keys, {required T def}) {
    dynamic current = this;

    for (final key in keys) {
      if (current is Map && current.containsKey(key)) {
        current = current[key];
      } else {
        return def;
      }
    }

    return current is T ? current : def;
  }

  /// ### Get List `<T>`
  List<T> getList<T>(List<String> keys, [List<T>? def]) {
    dynamic current = this;

    for (final key in keys) {
      if (current is Map && current.containsKey(key)) {
        current = current[key];
      } else {
        return def ?? [];
      }
    }

    if (current is List) {
      try {
        return current.cast<T>();
      } catch (_) {
        return def ?? [];
      }
    }

    return def ?? [];
  }

  /// ### Get Map List
  List<Map<String, dynamic>> getMapList(
    List<String> keys, [
    List<Map<String, dynamic>>? def,
  ]) {
    dynamic current = this;

    for (final key in keys) {
      if (current is Map && current.containsKey(key)) {
        current = current[key];
      } else {
        return def ?? [];
      }
    }

    if (current is List) {
      try {
        return current.cast<Map<String, dynamic>>();
      } catch (_) {
        return def ?? [];
      }
    }

    return def ?? [];
  }

  /// ### Get String
  void putMapList(String key, List<Map<String, dynamic>> value) {
    this[key] = value;
  }

  /// ### Get String List
  List<String> getStringList(List<String> keys, [List<String>? def]) {
    return getList<String>(keys, def ?? []);
  }

  /// ### Get Int List
  List<int> getIntList(List<String> keys, [List<int>? def]) {
    return getList<int>(keys, def ?? []);
  }

  /// ### Get Double List
  List<double> getDoubleList(List<String> keys, [List<double>? def]) {
    return getList<double>(keys, def ?? []);
  }
}
