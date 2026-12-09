import 'package:flutter/material.dart';
import 'package:ujian_praktikum_pemmob/app_config.dart';
import 'package:ujian_praktikum_pemmob/l10n/app_localizations.dart';
import 'package:ujian_praktikum_pemmob/state/app_state.dart';
import 'package:ujian_praktikum_pemmob/widgets/info_row.dart';
import 'package:ujian_praktikum_pemmob/widgets/theme_toggle_button.dart';

/// Halaman 1: Splash / Onboarding (identitas NIM + tombol masuk portal).
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key, required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(withNim(l10n.appTitle)),
        actions: [ThemeToggleButton(appState: appState)],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.event_available,
                    size: 96, color: theme.colorScheme.primary),
                const SizedBox(height: 16),
                Text(l10n.appTitle, style: theme.textTheme.headlineMedium),
                const SizedBox(height: 24),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        const InfoRow(label: 'NIM', value: kNim),
                        InfoRow(
                            label: l10n.studentName, value: kStudentFullName),
                        InfoRow(label: l10n.classLabel, value: kClassName),
                        InfoRow(label: l10n.nimCategory, value: kNimCategory),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                FilledButton.icon(
                  key: const Key('enterPortalButton'),
                  onPressed: () =>
                      Navigator.of(context).pushReplacementNamed('/home'),
                  icon: const Icon(Icons.login),
                  label: Text(l10n.enterPortal),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
