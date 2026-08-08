// ignore_for_file: public_member_api_docs

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dart_core_extensions/dart_core_extensions.dart';
import 'package:dart_core_extensions/src/int_size_label_extension.dart';
import 'package:dart_core_extensions/src/string_core_extensions.dart';

extension FileCoreExtensions on File {
  /// join path
  String join(String name) => path.join(name);

  /// file name
  String getName({bool withExt = true}) {
    return path.getName(withExt: withExt);
  }

  /// file extension
  String get extName => path.extName;

  /// file name without extension
  String get nameWithoutExt {
    return getName(withExt: false);
  }

  /// parent path
  String get parentPath => parent.path;

  /// parent directory
  Directory get parentDirectory => parent;

  /// exists
  bool get existsSync => this.existsSync();

  /// file size
  int get size => statSync().size;

  /// modified date
  DateTime get modified => statSync().modified;

  /// accessed date
  DateTime get accessed => statSync().accessed;

  /// changed date
  DateTime get changed => statSync().changed;

  /// empty file
  bool get isEmpty => size == 0;

  /// file size label
  String fileSizeLabel({int fixed = 2}) {
    return size.fileSizeLabel(asFixed: fixed);
  }

  // ==========================
  // Read
  // ==========================

  /// read text
  Future<String> readText({Encoding encoding = utf8}) {
    return readAsString(encoding: encoding);
  }

  /// read bytes
  Future<Uint8List> readBytes() async {
    return await readAsBytes();
  }

  /// open stream
  Stream<List<int>> openStream({int? start, int? end}) {
    return openRead(start, end);
  }

  // ==========================
  // Write
  // ==========================

  /// write text
  Future<File> writeText(
    String content, {
    Encoding encoding = utf8,
    bool flush = false,
  }) {
    return writeAsString(content, encoding: encoding, flush: flush);
  }

  /// write bytes
  Future<File> writeBytes(List<int> bytes, {bool flush = false}) {
    return writeAsBytes(bytes, flush: flush);
  }

  // ==========================
  // Copy / Move
  // ==========================

  Future<File> copyTo(String target) {
    return copy(target);
  }

  Future<File> renameTo(String target) {
    return rename(target);
  }

  // ==========================
  // Hash
  // ==========================

  /// md5 hash
  // Future<String> md5Hash() async {
  //   final digest = await openRead().transform(md5).single;

  //   return digest.toString();
  // }

  // ==========================
  // Lines
  // ==========================

  /// read lines
  Future<List<String>> readLines() async {
    return readAsLines();
  }

  // ==========================
  // Safe operations
  // ==========================

  Future<File> ensureCreate() async {
    if (!await exists()) {
      await create(recursive: true);
    }

    return this;
  }

  Future<void> deleteSafe() async {
    if (await exists()) {
      await delete();
    }
  }
}
