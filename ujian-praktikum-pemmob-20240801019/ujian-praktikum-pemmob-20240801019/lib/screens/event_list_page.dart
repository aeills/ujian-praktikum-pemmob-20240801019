import 'package:flutter/material.dart';
import 'package:ujian_praktikum_pemmob/l10n/app_localizations.dart';
import 'package:ujian_praktikum_pemmob/models/event_registration.dart';
import 'package:ujian_praktikum_pemmob/screens/event_detail_screen.dart';
import 'package:ujian_praktikum_pemmob/state/app_state.dart';

/// Halaman 2: Daftar Kegiatan Kampus.
/// NIM Ganjil -> wajib ListView (bukan GridView).
class EventListPage extends StatelessWidget {
  const EventListPage({super.key, required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        if (appState.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (appState.loadError != null) {
          return _Message(
            text: l10n.requestFailed,
            actionLabel: l10n.retry,
            onAction: appState.init,
          );
        }
        final events = appState.events;
        if (events.isEmpty) {
          return _Message(
            text: l10n.noEvents,
            actionLabel: l10n.reload,
            onAction: appState.reloadFromApi,
          );
        }
        return Column(
          children: [
            if (appState.isBusy) const LinearProgressIndicator(),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: events.length,
                itemBuilder: (context, i) => _EventTile(
                  appState: appState,
                  event: events[i],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _EventTile extends StatelessWidget {
  const _EventTile({required this.appState, required this.event});

  final AppState appState;
  final EventRegistration event;

  Future<void> _delete(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await appState.deleteEvent(event.id);
      messenger.showSnackBar(SnackBar(content: Text(l10n.deleteSuccess)));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.requestFailed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      child: ListTile(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) =>
                EventDetailScreen(appState: appState, eventId: event.id),
          ),
        ),
        leading: CircleAvatar(
          child: Icon(event.isRegistered ? Icons.check : Icons.event),
        ),
        title: Text(
          event.eventName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          event.description.replaceAll('\n', ' '),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: IconButton(
          tooltip: l10n.delete,
          icon: const Icon(Icons.delete_outline),
          onPressed: appState.isBusy ? null : () => _delete(context),
        ),
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({
    required this.text,
    required this.actionLabel,
    required this.onAction,
  });

  final String text;
  final String actionLabel;
  final Future<void> Function() onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(text, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            FilledButton(onPressed: onAction, child: Text(actionLabel)),
          ],
        ),
      ),
    );
  }
}
