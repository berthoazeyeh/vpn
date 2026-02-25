import 'package:flutter/material.dart';

export 'package:google_fonts/google_fonts.dart';
export 'package:easy_localization/easy_localization.dart';

export 'package:path_provider/path_provider.dart';
export 'package:intl/date_symbol_data_local.dart';
export 'package:flutter_screen_controller/flutter_screen_controller.dart';
export 'package:skeletonizer/skeletonizer.dart' hide TextDirection;
export 'package:auto_route/auto_route.dart';
export 'package:provider/provider.dart';
export 'package:vpn_app/gen/locale_keys.g.dart';
export 'package:vpn_app/gen/assets.gen.dart';

extension ContextExtention on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeigth => MediaQuery.of(this).size.height;
}

extension ThemeContextX on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
  ColorScheme get cs => Theme.of(this).colorScheme;
  ThemeData get theme => Theme.of(this);
}
