import 'package:flutter/material.dart';
import 'package:vpn_app/vpn_app.dart';

import 'app_widget.dart';
import 'init_application.dart';

void main() async {
  await InitApplication.initMyApplication();
  await EasyLocalization.ensureInitialized();

  runApp(AppWidget());
}
