import 'package:flutter/material.dart';
import 'package:ujian_praktikum_pemmob/app_config.dart';
import 'package:ujian_praktikum_pemmob/l10n/app_localizations.dart';
import 'package:ujian_praktikum_pemmob/state/app_state.dart';
import 'package:ujian_praktikum_pemmob/widgets/info_row.dart';

/// Halaman 5: Profil & Pengaturan (statistik, bahasa ID/EN, dark mode, identitas).
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        return ListView(
          padding: const EdgeInsets.symmetric(vertical: 8),
          children: [
            Card(
              child: ListTile(
                leading: const Icon(Icons.bar_chart),
                title: Text(l10n.joinedEvents),
                subtitle: Text(
                  l10n.joinedOutOf(appState.joinedCount, appState.totalCount),
                ),
                trailing: Text(
                  '${appState.joinedCount}',
                  style: theme.textTheme.headlineMedium,
                ),
              ),
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.language, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 8),
                    SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(value: 'en', label: Text('English')),
                        ButtonSegment(value: 'id', label: Text('Indonesia')),
                      ],
                      selected: {appState.locale.languageCode},
                      onSelectionChanged: (selection) =>
                          appState.setLocale(Locale(selection.first)),
                    ),
                  ],
                ),
              ),
            ),
            Card(
              child: SwitchListTile(
                secondary: const Icon(Icons.dark_mode),
                title: Text(l10n.darkMode),
                value: appState.themeMode == ThemeMode.dark,
                onChanged: appState.setDarkMode,
              ),
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    InfoRow(label: l10n.studentName, value: kStudentFullName),
                    const InfoRow(label: 'NIM', value: kNim),
                    InfoRow(label: l10n.nimCategory, value: kNimCategory),
                    InfoRow(label: l10n.classLabel, value: kClassName),
                    InfoRow(label: l10n.examPackage, value: kExamPackage),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
