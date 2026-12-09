import 'package:flutter/material.dart';
import 'package:ujian_praktikum_pemmob/l10n/app_localizations.dart';
import 'package:ujian_praktikum_pemmob/models/event_registration.dart';
import 'package:ujian_praktikum_pemmob/state/app_state.dart';

/// Halaman 4: Ringkasan Kegiatan Diikuti (lokasi pendaftaran + batalkan pendaftaran).
class JoinedEventsPage extends StatelessWidget {
  const JoinedEventsPage({super.key, required this.appState});

  final AppState appState;

  Future<void> _cancel(BuildContext context, EventRegistration e) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await appState.cancelRegistration(e.id);
      messenger.showSnackBar(SnackBar(content: Text(l10n.cancelSuccess)));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.requestFailed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final joined = appState.joinedEvents;
        return Column(
          children: [
            if (appState.isBusy) const LinearProgressIndicator(),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '${l10n.joinedEvents}: ${joined.length}',
                  style: theme.textTheme.titleMedium,
                ),
              ),
            ),
            Expanded(
              child: joined.isEmpty
                  ? Center(child: Text(l10n.noJoinedEvents))
                  : ListView.builder(
                      itemCount: joined.length,
                      itemBuilder: (context, i) {
                        final e = joined[i];
                        return Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(e.eventName,
                                    style: theme.textTheme.titleMedium),
                                const SizedBox(height: 4),
                                Text('${l10n.studentName}: ${e.studentName}'),
                                Text(
                                  '${l10n.location}: '
                                  '${e.latitude.toStringAsFixed(5)}, '
                                  '${e.longitude.toStringAsFixed(5)}',
                                ),
                                const SizedBox(height: 8),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: OutlinedButton(
                                    onPressed: appState.isBusy
                                        ? null
                                        : () => _cancel(context, e),
                                    child: Text(l10n.cancelRegistration),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}
