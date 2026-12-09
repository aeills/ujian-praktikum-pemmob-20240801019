import 'package:flutter/material.dart';
import 'package:ujian_praktikum_pemmob/app_config.dart';
import 'package:ujian_praktikum_pemmob/l10n/app_localizations.dart';
import 'package:ujian_praktikum_pemmob/screens/event_list_page.dart';
import 'package:ujian_praktikum_pemmob/screens/joined_events_page.dart';
import 'package:ujian_praktikum_pemmob/screens/profile_page.dart';
import 'package:ujian_praktikum_pemmob/state/app_state.dart';
import 'package:ujian_praktikum_pemmob/widgets/theme_toggle_button.dart';

/// Kerangka utama: AppBar '[NIM] - [Judul]' + BottomNavigationBar untuk
/// Halaman 2 (Daftar Kegiatan), 4 (Ringkasan Diikuti), 5 (Profil & Pengaturan).
class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.appState});

  final AppState appState;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = widget.appState;
    final titles = [
      l10n.appTitle,
      l10n.registrationSummary,
      l10n.profileSettings,
    ];
    final pages = [
      EventListPage(appState: state),
      JoinedEventsPage(appState: state),
      ProfilePage(appState: state),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(withNim(titles[_index])),
        actions: [ThemeToggleButton(appState: state)],
      ),
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.event),
            label: l10n.appTitle,
          ),
          NavigationDestination(
            icon: const Icon(Icons.checklist),
            label: l10n.joinedEvents,
          ),
          NavigationDestination(
            icon: const Icon(Icons.person),
            label: l10n.profileSettings,
          ),
        ],
      ),
    );
  }
}
