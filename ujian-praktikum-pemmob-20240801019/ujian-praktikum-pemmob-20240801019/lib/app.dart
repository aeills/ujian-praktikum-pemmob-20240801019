import 'package:flutter/material.dart';
import 'package:ujian_praktikum_pemmob/l10n/app_localizations.dart';
import 'package:ujian_praktikum_pemmob/screens/main_shell.dart';
import 'package:ujian_praktikum_pemmob/screens/splash_screen.dart';
import 'package:ujian_praktikum_pemmob/state/app_state.dart';
import 'package:ujian_praktikum_pemmob/theme/app_theme.dart';

class CampusEventsApp extends StatelessWidget {
  const CampusEventsApp({super.key, required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: appState.themeMode,
          locale: appState.locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          initialRoute: '/',
          routes: {
            '/': (_) => SplashScreen(appState: appState),
            '/home': (_) => MainShell(appState: appState),
          },
        );
      },
    );
  }
}
