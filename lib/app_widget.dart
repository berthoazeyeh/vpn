import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:vpn_app/src/constants/app_theme.dart';
import 'package:vpn_app/src/router/app_router.dart';
import 'package:vpn_app/vpn_app.dart';
import 'package:moment_dart/moment_dart.dart';

class AppWidget extends StatelessWidget {
  AppWidget({super.key});

  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    const supportedLocales = [Locale('fr'), Locale('en')];

    debugPrint(kIsWeb.toString());
    return EasyLocalization(
      path: 'assets/i18n',
      useOnlyLangCode: true,
      supportedLocales: supportedLocales,
      fallbackLocale: supportedLocales.first,

      child: Builder(
        builder: (context) {
          if (context.locale.languageCode == 'fr') {
            Moment.setGlobalLocalization(MomentLocalizations.fr());
          } else {
            Moment.setGlobalLocalization(MomentLocalizations.enUS());
          }
          debugPrint(context.locale.toString());
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            routerConfig: _appRouter.config(),
            themeMode: ThemeMode.dark,
            theme: AppTheme.light(),
            locale: context.locale,
            darkTheme: AppTheme.dark(),
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
          );
        },
      ),
    );
  }
}
