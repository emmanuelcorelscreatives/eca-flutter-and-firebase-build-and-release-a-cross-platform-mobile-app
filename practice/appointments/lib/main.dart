import 'package:flutter/material.dart';

import 'appointments.dart';

void main() => runApp(const AppointmentApp());

class AppointmentApp extends StatefulWidget {
  const AppointmentApp({super.key, this.lab});
  final AppointmentLab? lab;

  @override
  State<AppointmentApp> createState() => _AppointmentAppState();
}

class _AppointmentAppState extends State<AppointmentApp> {
  late final AppointmentLab lab = widget.lab ?? AppointmentLab();

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Appointments — LOCAL simulation',
    theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
    home: AppointmentHome(lab: lab),
  );
}

class AppointmentHome extends StatefulWidget {
  const AppointmentHome({super.key, required this.lab});
  final AppointmentLab lab;
  @override
  State<AppointmentHome> createState() => _AppointmentHomeState();
}

class _AppointmentHomeState extends State<AppointmentHome> {
  String message = '';
  Preview? preview;

  void change(VoidCallback action) => setState(() {
    action();
    message = '';
    preview = null;
  });

  Future<void> edit(String id) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => AppointmentEditor(lab: widget.lab, id: id),
      ),
    );
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final lab = widget.lab;
    return Scaffold(
      appBar: AppBar(title: const Text('LOCAL simulation — no Firebase')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Memory only. Restart discards records and preferences. '
              'Demo accounts are not authentication.',
            ),
            if (lab.account == null) ...[
              for (final account in DemoAccount.values)
                FilledButton(
                  onPressed: () => change(() => lab.signIn(account)),
                  child: Text('Continue as ${account.name} (demo)'),
                ),
            ] else ...[
              Text('Demo account: ${lab.account!.name}'),
              TextButton(
                onPressed: () => change(lab.signOut),
                child: const Text('Sign out'),
              ),
              SwitchListTile(
                title: const Text('Simulated connection'),
                value: lab.online,
                onChanged: (value) => change(() => lab.setOnline(value)),
              ),
              if (lab.visible.isEmpty) const Text('No appointments'),
              for (final item in lab.visible)
                Card(
                  child: ListTile(
                    title: Text(item.title),
                    subtitle: Text(
                      '${item.time} · revision ${item.revision}'
                      '${lab.draft(item.id) == null ? '' : ' · local draft (not confirmed)'}',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => edit(item.id),
                  ),
                ),
              SwitchListTile(
                title: const Text('Optional simulated alerts'),
                value: lab.alertsEnabled,
                onChanged: (value) => change(() => lab.setAlertsEnabled(value)),
              ),
              DropdownButtonFormField<DevicePermission>(
                initialValue: lab.permission,
                decoration: const InputDecoration(
                  labelText: 'Simulated OS permission',
                ),
                items: [
                  for (final permission in DevicePermission.values)
                    DropdownMenuItem(
                      value: permission,
                      child: Text(permission.name),
                    ),
                ],
                onChanged: (value) {
                  if (value != null)
                    change(() => lab.simulatePermission(value));
                },
              ),
              OutlinedButton(
                onPressed: () => setState(() {
                  preview = lab.makePreview();
                  message = preview == null
                      ? 'Preview blocked by choice or permission'
                      : 'SIMULATED — no push sent';
                }),
                child: const Text('Simulate appointment update'),
              ),
              if (preview != null)
                TextButton(
                  onPressed: () => setState(() {
                    message = lab.canOpenPreview(preview!)
                        ? 'Opened simulated appointment list'
                        : 'Preview no longer available';
                    preview = null;
                  }),
                  child: Text(preview!.text),
                ),
              Text(message),
            ],
          ],
        ),
      ),
    );
  }
}

class AppointmentEditor extends StatefulWidget {
  const AppointmentEditor({super.key, required this.lab, required this.id});
  final AppointmentLab lab;
  final String id;
  @override
  State<AppointmentEditor> createState() => _AppointmentEditorState();
}

class _AppointmentEditorState extends State<AppointmentEditor> {
  final form = GlobalKey<FormState>();
  late final TextEditingController title;
  String message = '';

  @override
  void initState() {
    super.initState();
    title = TextEditingController(
      text:
          widget.lab.draft(widget.id)?.title ??
          widget.lab.appointment(widget.id)!.title,
    );
  }

  @override
  void dispose() {
    title.dispose();
    super.dispose();
  }

  void perform(VoidCallback action) => setState(() {
    try {
      action();
    } on StateError catch (error) {
      message = error.message;
    } on FormatException catch (error) {
      message = error.message;
    }
  });

  @override
  Widget build(BuildContext context) {
    final lab = widget.lab;
    final id = widget.id;
    final row = lab.appointment(id)!;
    final pending = lab.draft(id);
    return Scaffold(
      appBar: AppBar(title: const Text('Appointment details and edit')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Last known: ${row.title} · revision ${row.revision}'),
            Text(lab.online ? 'Simulation online' : 'Cache only — offline'),
            Form(
              key: form,
              child: TextFormField(
                controller: title,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: AppointmentLab.validateTitle,
              ),
            ),
            FilledButton(
              onPressed: () {
                if (!form.currentState!.validate()) return;
                perform(() {
                  lab.queueEdit(id, title.text);
                  message = 'Draft queued — not confirmed';
                });
              },
              child: const Text('Queue draft'),
            ),
            OutlinedButton(
              onPressed: () => perform(() {
                message = 'Sync: ${lab.sync(id).name} (simulation)';
              }),
              child: const Text('Sync draft'),
            ),
            OutlinedButton(
              onPressed: () => perform(() {
                lab.simulateRemoteEdit(id, 'Other device edit');
                message = 'Simulated other-device revision advanced';
              }),
              child: const Text('Simulate other device edit'),
            ),
            SwitchListTile(
              title: const Text('Simulated connection'),
              value: lab.online,
              onChanged: (value) => perform(() {
                lab.setOnline(value);
              }),
            ),
            if (pending != null)
              Text(
                'Unsaved proposal: ${pending.title} · base ${pending.baseRevision}',
              ),
            if (lab.hasConflict(id)) ...[
              const Text(
                'Conflict: review last-known value and proposal before rebasing.',
              ),
              OutlinedButton(
                onPressed: () => perform(() {
                  lab.rebaseAfterReview(id, row.revision);
                  message =
                      'Reviewed base updated; select Sync draft separately';
                }),
                child: const Text('Reviewed — rebase proposal'),
              ),
            ],
            TextButton(
              onPressed: () => perform(() {
                lab.discardDraft(id);
                title.text = row.title;
                message = 'Draft discarded';
              }),
              child: const Text('Discard draft'),
            ),
            Text(message),
            const Text(
              'Back without Queue discards typed changes. Queued drafts survive '
              'navigation only, not sign-out or process restart.',
            ),
          ],
        ),
      ),
    );
  }
}
