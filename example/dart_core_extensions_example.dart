// ignore_for_file: unused_import, unused_local_variable
import 'package:dart_core_extensions/dart_core_extensions.dart';
import 'package:dart_core_extensions/src/time/duration_eta_extensions.dart';
import 'package:dart_core_extensions/src/string_core_extensions.dart';

void main() async {
  final p = PathBuf(
    '/home/thancoder/projects/dart_plugins/dart_core_extensions/name.png',
  );

  print(p.basename);
  print(p.fileName.onlyName);
}
