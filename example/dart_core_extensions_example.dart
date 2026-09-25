// ignore_for_file: unused_import, unused_local_variable
import 'package:dart_core_extensions/dart_core_extensions.dart';
import 'package:dart_core_extensions/src/time/duration_eta_extensions.dart';

void main() async {
  Map<String, dynamic> m = {};

  print(m.getMap('key', {'name': 'than'}));
  final h = 0;
  print(h.zeroOr(10));

  final age = 0;

  print(age.zeroOr(20));
}
