import 'package:flutter/material.dart';
import 'package:ujian_praktikum_pemmob/l10n/app_localizations.dart';
import 'package:ujian_praktikum_pemmob/state/app_state.dart';

/// Tombol switch Light Mode / Dark Mode pada AppBar.
class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key, required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final dark = appState.themeMode == ThemeMode.dark;
        return IconButton(
          key: const Key('themeToggle'),
          tooltip: l10n.darkMode,
          icon: Icon(dark ? Icons.light_mode : Icons.dark_mode),
          onPressed: () => appState.setDarkMode(!dark),
        );
      },
    );
  }
}
