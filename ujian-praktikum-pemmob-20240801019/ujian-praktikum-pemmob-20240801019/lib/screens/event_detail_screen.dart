import 'package:flutter/material.dart';
import 'package:ujian_praktikum_pemmob/app_config.dart';
import 'package:ujian_praktikum_pemmob/l10n/app_localizations.dart';
import 'package:ujian_praktikum_pemmob/state/app_state.dart';
import 'package:ujian_praktikum_pemmob/widgets/theme_toggle_button.dart';

/// Halaman 3: Detail Kegiatan & Form Pendaftaran (+ ambil koordinat LBS saat Daftar).
class EventDetailScreen extends StatefulWidget {
  const EventDetailScreen({
    super.key,
    required this.appState,
    required this.eventId,
  });

  final AppState appState;
  final int eventId;

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    if (!_formKey.currentState!.validate()) return;
    try {
      final point = await widget.appState
          .register(widget.eventId, _nameController.text);
      final msg = point.isFallback
          ? '${l10n.registerSuccess} ${l10n.usingFallbackLocation}'
          : l10n.registerSuccess;
      messenger.showSnackBar(SnackBar(content: Text(msg)));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.requestFailed)));
    }
  }

  Future<void> _cancel() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await widget.appState.cancelRegistration(widget.eventId);
      messenger.showSnackBar(SnackBar(content: Text(l10n.cancelSuccess)));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.requestFailed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final state = widget.appState;

    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final event = state.byId(widget.eventId);
        return Scaffold(
          appBar: AppBar(
            title: Text(withNim(l10n.eventDetail)),
            actions: [ThemeToggleButton(appState: state)],
          ),
          body: event == null
              ? Center(child: Text(l10n.noEvents))
              : Column(
                  children: [
                    if (state.isBusy) const LinearProgressIndicator(),
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        children: [
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(l10n.eventName,
                                      style: theme.textTheme.labelMedium),
                                  Text(event.eventName,
                                      style: theme.textTheme.titleLarge),
                                  const SizedBox(height: 12),
                                  Text(l10n.description,
                                      style: theme.textTheme.labelMedium),
                                  Text(event.description),
                                  const SizedBox(height: 12),
                                  Chip(
                                    avatar: Icon(
                                      event.isRegistered
                                          ? Icons.check_circle
                                          : Icons.radio_button_unchecked,
                                      size: 18,
                                    ),
                                    label: Text(event.isRegistered
                                        ? l10n.registered
                                        : l10n.notRegistered),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Card(
                            child: ListTile(
                              leading: const Icon(Icons.location_on),
                              title: Text(l10n.location),
                              subtitle: Text(
                                event.isRegistered
                                    ? '${event.latitude.toStringAsFixed(5)}, '
                                        '${event.longitude.toStringAsFixed(5)}'
                                    : l10n.locationNotCaptured,
                              ),
                            ),
                          ),
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: event.isRegistered
                                  ? Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                            '${l10n.studentName}: ${event.studentName}'),
                                        const SizedBox(height: 12),
                                        OutlinedButton.icon(
                                          key: const Key('cancelButton'),
                                          onPressed:
                                              state.isBusy ? null : _cancel,
                                          icon: const Icon(Icons.cancel),
                                          label:
                                              Text(l10n.cancelRegistration),
                                        ),
                                      ],
                                    )
                                  : Form(
                                      key: _formKey,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          TextFormField(
                                            controller: _nameController,
                                            decoration: InputDecoration(
                                              labelText: l10n.studentName,
                                              hintText: l10n.enterStudentName,
                                              border:
                                                  const OutlineInputBorder(),
                                            ),
                                            validator: (value) {
                                              if (value == null ||
                                                  value.trim().isEmpty) {
                                                return l10n
                                                    .studentNameRequired;
                                              }
                                              return null;
                                            },
                                          ),
                                          const SizedBox(height: 12),
                                          FilledButton.icon(
                                            key: const Key('registerButton'),
                                            onPressed:
                                                state.isBusy ? null : _register,
                                            icon: state.isBusy
                                                ? const SizedBox(
                                                    width: 16,
                                                    height: 16,
                                                    child:
                                                        CircularProgressIndicator(
                                                            strokeWidth: 2),
                                                  )
                                                : const Icon(Icons.how_to_reg),
                                            label: Text(l10n.register),
                                          ),
                                        ],
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }
}
