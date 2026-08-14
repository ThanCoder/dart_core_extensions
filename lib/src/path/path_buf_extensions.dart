// ignore_for_file: public_member_api_docs

import 'dart:io';

import 'package:dart_core_extensions/dart_core_extensions.dart';
import 'package:dart_core_extensions/src/path/path_buf.dart';

extension PathBufExtensionsStr on String {
  /// join(path)
  String join(String name) => '$this${Platform.pathSeparator}$name';

  PathBuf get pathBuf => PathBuf(this);
}

extension PathBufExtensionsFile on File {
  PathBuf get pathBuf => PathBuf(path);
}

extension PathBufExtensionsFileSystemEntity on FileSystemEntity {
  PathBuf get pathBuf => PathBuf(path);
}

extension PathBufExtensions on PathBuf {
  /// file system type
  FileSystemEntityType get entityType {
    return FileSystemEntity.typeSync(path);
  }

  /// File object
  File get file => File(path);

  /// Directory object
  Directory get directory => Directory(path);

  /// exists
  Future<bool> get exists async {
    return await FileSystemEntity.type(path) != FileSystemEntityType.notFound;
  }

  /// filename
  String get fileName {
    return normalizePath.split(Platform.pathSeparator).last;
  }

  /// extension
  String get extension {
    final name = fileName;

    final index = name.lastIndexOf('.');

    if (index <= 0) {
      return '';
    }

    return name.substring(index + 1);
  }

  /// Only Name
  String get nameWithoutExtension => path.getName(withExt: false);

  /// filename without extension
  String get basename {
    final name = fileName;

    final index = name.lastIndexOf('.');

    if (index <= 0) {
      return name;
    }

    return name.substring(0, index);
  }

  /// parent path
  PathBuf get parent {
    final clean = cleanedPath;

    final index = clean.lastIndexOf(Platform.pathSeparator);

    if (index <= 0) {
      return this;
    }

    return PathBuf(clean.substring(0, index));
  }

  /// parent string path
  String get parentPath => parent.path;

  /// remove last slash
  String get cleanedPath {
    final value = normalizePath;

    if (value.length <= 1) {
      return value;
    }

    return value.endsWith(Platform.pathSeparator)
        ? value.substring(0, value.length - 1)
        : value;
  }

  /// normalize slash
  String get normalizePath {
    return path
        .replaceAll('\\', Platform.pathSeparator)
        .replaceAll('/', Platform.pathSeparator);
  }

  /// relative path
  PathBuf relativeTo(PathBuf base) {
    final current = cleanedPath;
    final root = base.cleanedPath;

    if (current.startsWith('$root${Platform.pathSeparator}')) {
      return PathBuf(current.substring(root.length + 1));
    }

    return this;
  }

  /// join child path
  PathBuf join(String child) {
    return PathBuf('$cleanedPath${Platform.pathSeparator}$child');
  }

  /// old name
  PathBuf pathJoin(String name) {
    return join(name);
  }

  /// absolute path
  PathBuf get absolute {
    return PathBuf(directory.absolute.path);
  }
}
