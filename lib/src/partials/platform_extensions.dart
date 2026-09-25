// ignore_for_file: public_member_api_docs

import 'dart:io';

extension TPlatform on Platform {
  /// `linux`,`macos`,`window`
  static bool get isDesktop {
    return Platform.isLinux || Platform.isMacOS || Platform.isWindows;
  }

  /// `android`,`ios`
  static bool get isMobile {
    return Platform.isAndroid || Platform.isIOS;
  }
}
