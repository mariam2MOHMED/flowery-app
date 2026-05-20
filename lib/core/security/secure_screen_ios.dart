import 'package:flutter/material.dart';
import 'package:screen_security/screen_security.dart';

mixin SecureScreenIos<T extends StatefulWidget> on State<T> {
  final ScreenSecurity _screenSecurity = ScreenSecurity();

  @override
  void initState() {
    _enableSecureScreen();
    super.initState();
  }

  Future<void> _enableSecureScreen() async {
    try {
      await _screenSecurity.enable();
      debugPrint("Secure Screen  (iOS) ${widget.runtimeType}");
    } catch (error) {
      debugPrint(" Failed to secure screen: $error");
    }
  }

  Future<void> _disableSecureScreen() async {
    try {
      await _screenSecurity.disable();
      debugPrint("Screen Security (iOS) Removed ${widget.runtimeType}");
    } catch (error) {
      debugPrint(" Failed to secure screen: $error");
    }
  }

  @override
  void dispose() {
    _disableSecureScreen();
    super.dispose();
  }
}
