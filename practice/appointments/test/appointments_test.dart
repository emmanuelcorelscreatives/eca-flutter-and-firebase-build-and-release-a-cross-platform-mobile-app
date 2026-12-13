import 'package:flutter_test/flutter_test.dart';
import 'package:course_appointments/appointments.dart';

void main() {
  late AppointmentLab lab;
  setUp(() {
    lab = AppointmentLab()..signIn(DemoAccount.alex);
  });

  test('only current demo account records are visible', () {
    expect(lab.visible.map((a) => a.id), ['service-1', 'service-2']);
    expect(() => lab.queueEdit('service-3', 'Private'), throwsStateError);
    expect(() => lab.visible.clear(), throwsUnsupportedError);
    lab.signIn(DemoAccount.morgan);
    expect(lab.visible.single.id, 'service-3');
  });
  test(
    'validation trims, rejects empty and over 80 without changing state',
    () {
      for (final title in ['', '   ', List.filled(81, 'x').join()]) {
        expect(() => lab.queueEdit('service-1', title), throwsFormatException);
        expect(lab.draft('service-1'), isNull);
      }
      lab.queueEdit('service-1', '  Revised visit  ');
      expect(lab.draft('service-1')!.title, 'Revised visit');
    },
  );
  test('offline pending is not confirmed; reconnect does not auto-save', () {
    lab.setOnline(false);
    lab.queueEdit('service-1', 'Local edit');
    expect(lab.sync('service-1'), SyncResult.offline);
    expect(lab.appointment('service-1')!.revision, 1);
    lab.setOnline(true);
    expect(lab.draft('service-1'), isNotNull);
    expect(lab.sync('service-1'), SyncResult.saved);
    expect(lab.appointment('service-1')!.revision, 2);
    expect(lab.draft('service-1'), isNull);
    expect(lab.sync('service-1'), SyncResult.noDraft);
  });
  test(
    'stale proposal survives conflict; explicit review then separate save',
    () {
      lab.setOnline(false);
      lab.queueEdit('service-1', 'Phone proposal');
      lab.simulateRemoteEdit('service-1', 'Tablet value');
      lab.queueEdit('service-1', 'Phone revised proposal');
      expect(lab.draft('service-1')!.baseRevision, 1);
      lab.setOnline(true);
      expect(lab.sync('service-1'), SyncResult.conflict);
      expect(lab.appointment('service-1')!.title, 'Tablet value');
      expect(lab.draft('service-1')!.title, 'Phone revised proposal');
      expect(() => lab.queueEdit('service-1', 'Bypass'), throwsStateError);
      expect(() => lab.rebaseAfterReview('service-1', 1), throwsStateError);
      lab.rebaseAfterReview('service-1', 2);
      expect(lab.appointment('service-1')!.revision, 2);
      expect(lab.sync('service-1'), SyncResult.saved);
      expect(lab.appointment('service-1')!.revision, 3);
    },
  );
  test(
    'second racing revision conflicts again instead of silent overwrite',
    () {
      lab.queueEdit('service-1', 'Proposal');
      lab.simulateRemoteEdit('service-1', 'Remote');
      lab.sync('service-1');
      lab.rebaseAfterReview('service-1', 2);
      lab.simulateRemoteEdit('service-1', 'New remote');
      expect(lab.sync('service-1'), SyncResult.conflict);
      lab.discardDraft('service-1');
      expect(lab.appointment('service-1')!.title, 'New remote');
      expect(lab.hasConflict('service-1'), isFalse);
    },
  );
  test(
    'signout clears cache and drafts, offline account switch leaks nothing',
    () {
      lab.queueEdit('service-1', 'Sensitive draft');
      lab.setOnline(false);
      lab.signIn(DemoAccount.morgan);
      expect(lab.visible, isEmpty);
      expect(lab.draft('service-1'), isNull);
      lab.signOut();
      expect(lab.account, isNull);
      expect(() => lab.sync('service-1'), throwsStateError);
    },
  );
  test('preview requires account preference AND permission; open rechecks', () {
    expect(lab.makePreview(), isNull);
    lab.setAlertsEnabled(true);
    for (final state in [DevicePermission.notAsked, DevicePermission.denied]) {
      lab.simulatePermission(state);
      expect(lab.makePreview(), isNull);
    }
    lab.simulatePermission(DevicePermission.allowed);
    final preview = lab.makePreview()!;
    expect(lab.canOpenPreview(preview), isTrue);
    expect(preview.text, isNot(contains('Service visit')));
    lab.setAlertsEnabled(false);
    expect(lab.canOpenPreview(preview), isFalse);
    lab.setAlertsEnabled(true);
    lab.simulatePermission(DevicePermission.denied);
    expect(lab.canOpenPreview(preview), isFalse);
  });
  test('preview cannot cross session; preference is scoped to account', () {
    lab.setAlertsEnabled(true);
    lab.simulatePermission(DevicePermission.allowed);
    final old = lab.makePreview()!;
    lab.signIn(DemoAccount.morgan);
    expect(lab.alertsEnabled, isFalse);
    expect(lab.canOpenPreview(old), isFalse);
    lab.signIn(DemoAccount.alex);
    expect(lab.alertsEnabled, isTrue);
    expect(lab.canOpenPreview(old), isFalse);
  });
  test('diagnostics exclude exception values', () {
    final summary = safeSaveDiagnostic(
      StateError('Mira mira@example.test apt-017'),
    );
    expect(summary, 'appointment_save_failed:appointment_edit_save');
    for (final value in ['Mira', 'mira@example.test', 'apt-017']) {
      expect(summary, isNot(contains(value)));
    }
  });
}
