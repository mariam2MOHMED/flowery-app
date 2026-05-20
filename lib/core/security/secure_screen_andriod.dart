import 'package:flutter/material.dart';
import 'package:flutter_windowmanager/flutter_windowmanager.dart';

mixin SecureScreenAndriod<T extends StatefulWidget> on State<T> {
  @override
  void initState() {
    _enableSecureScreen();
    super.initState();
  }

  Future<void> _enableSecureScreen() async {
    try {
      await FlutterWindowManager.addFlags(FlutterWindowManager.FLAG_SECURE);
      debugPrint("Secure Screen ${widget.runtimeType}");
    } catch (error) {
      debugPrint(" Failed to secure screen: $error");
    }
  }

  Future<void> _disableSecureScreen() async {
    try {
      await FlutterWindowManager.clearFlags(FlutterWindowManager.FLAG_SECURE);
      debugPrint("Screen Security Removed - ${widget.runtimeType}");
    } catch (error) {
      debugPrint(" Failed to remove secure flag: $error");
    }
  }

  @override
  void dispose() {
    _disableSecureScreen();
    super.dispose();
  }
}
