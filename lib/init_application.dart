import 'package:vpn_app/vpn_app.dart';

import 'package:flutter/material.dart';

class InitApplication {
  static Future<void> initMyApplication() async {
    WidgetsFlutterBinding.ensureInitialized();
    await EasyLocalization.ensureInitialized();

    await initializeDateFormatting('fr_FR');
  }
}
