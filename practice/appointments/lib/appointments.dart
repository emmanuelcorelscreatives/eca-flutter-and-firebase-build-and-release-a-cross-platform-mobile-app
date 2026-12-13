/// In-memory teaching model, not a security boundary or a Firebase SDK fake.
enum DemoAccount { alex, morgan }

enum SyncResult { offline, conflict, saved, noDraft }

enum DevicePermission { notAsked, denied, allowed }

class Appointment {
  const Appointment(this.id, this.owner, this.title, this.time, this.revision);

  final String id;
  final DemoAccount owner;
  final String title;
  final String time;
  final int revision;

  Appointment _nextTitle(String title) =>
      Appointment(id, owner, title, time, revision + 1);
}

class Draft {
  const Draft._(this.title, this.baseRevision);
  final String title;
  final int baseRevision;
}

class Preview {
  const Preview._(this._account, this._session);
  final DemoAccount _account;
  final int _session;

  // Not a device notification or a payload containing appointment data.
  String get text => 'You have an appointment update. Open the app to view it.';
}

class AppointmentLab {
  AppointmentLab({bool seed = true}) {
    if (!seed) return;
    for (final item in const [
      Appointment(
        'service-1',
        DemoAccount.alex,
        'Service visit',
        'Tue 09:00',
        1,
      ),
      Appointment(
        'service-2',
        DemoAccount.alex,
        'Follow-up call',
        'Thu 14:00',
        1,
      ),
      Appointment(
        'service-3',
        DemoAccount.morgan,
        'Sink repair',
        'Fri 11:00',
        1,
      ),
    ]) {
      _server[item.id] = item;
    }
  }

  final _server = <String, Appointment>{};
  final _cache = <String, Appointment>{};
  final _drafts = <String, Draft>{};
  final _conflicts = <String>{};
  final _preferences = <DemoAccount, bool>{};
  bool _online = true;
  DemoAccount? _account;
  int _session = 0;
  DevicePermission _permission = DevicePermission.notAsked;

  DemoAccount? get account => _account;
  bool get online => _online;
  bool get alertsEnabled => _preferences[_account] ?? false;
  DevicePermission get permission => _permission;
  List<Appointment> get visible => List.unmodifiable(_cache.values);

  void signIn(DemoAccount account) {
    signOut();
    _account = account;
    if (_online) _refresh();
  }

  void signOut() {
    _session++;
    _account = null;
    _cache.clear();
    _drafts.clear();
    _conflicts.clear();
  }

  void setOnline(bool online) {
    _online = online;
    if (online) _refresh();
  }

  void _refresh() {
    _cache
      ..clear()
      ..addEntries(
        _server.entries.where((entry) => entry.value.owner == _account),
      );
  }

  Appointment? appointment(String id) => _cache[id];
  Draft? draft(String id) => _drafts[id];
  bool hasConflict(String id) => _conflicts.contains(id);

  static String? validateTitle(String? input) {
    final title = input?.trim() ?? '';
    if (title.isEmpty || title.runes.length > 80) {
      return 'Enter a title of 1 to 80 characters';
    }
    return null;
  }

  String _checkedTitle(String input) {
    final error = validateTitle(input);
    if (error != null) throw FormatException(error);
    return input.trim();
  }

  Appointment _owned(String id) {
    final row = _cache[id];
    if (row == null) throw StateError('Appointment unavailable');
    return row;
  }

  void queueEdit(String id, String input) {
    final row = _owned(id);
    if (hasConflict(id)) throw StateError('Review conflict before editing');
    final base = _drafts[id]?.baseRevision ?? row.revision;
    _drafts[id] = Draft._(_checkedTitle(input), base);
  }

  /// Models another device editing the same owner's record, not an admin bypass.
  void simulateRemoteEdit(String id, String input) {
    _owned(id);
    _server[id] = _server[id]!._nextTitle(_checkedTitle(input));
    if (_online) _refresh();
  }

  SyncResult sync(String id) {
    _owned(id);
    final pending = _drafts[id];
    if (pending == null) return SyncResult.noDraft;
    if (!_online) return SyncResult.offline;
    final current = _server[id]!;
    if (current.revision != pending.baseRevision) {
      _cache[id] = current;
      _conflicts.add(id);
      return SyncResult.conflict;
    }
    final saved = current._nextTitle(pending.title);
    _server[id] = _cache[id] = saved;
    discardDraft(id);
    return SyncResult.saved;
  }

  /// Explicitly adopt the reviewed revision as a new base; does not save.
  void rebaseAfterReview(String id, int reviewedRevision) {
    final row = _owned(id);
    if (!hasConflict(id) ||
        !_online ||
        row.revision != reviewedRevision ||
        _server[id]!.revision != reviewedRevision) {
      throw StateError('Refresh and review the current simulated revision');
    }
    _drafts[id] = Draft._(_drafts[id]!.title, reviewedRevision);
    _conflicts.remove(id);
  }

  void discardDraft(String id) {
    _owned(id);
    _drafts.remove(id);
    _conflicts.remove(id);
  }

  void setAlertsEnabled(bool enabled) {
    final owner = _account;
    if (owner == null) throw StateError('Choose a demo account first');
    _preferences[owner] = enabled;
  }

  void simulatePermission(DevicePermission permission) =>
      _permission = permission;

  Preview? makePreview() {
    final owner = _account;
    if (owner == null ||
        !alertsEnabled ||
        permission != DevicePermission.allowed) {
      return null;
    }
    return Preview._(owner, _session);
  }

  bool canOpenPreview(Preview preview) =>
      preview._account == _account &&
      preview._session == _session &&
      alertsEnabled &&
      permission == DevicePermission.allowed;
}

/// Opt-in local diagnostic output. Never serialize the original exception.
String safeSaveDiagnostic(Object error) =>
    'appointment_save_failed:appointment_edit_save';
