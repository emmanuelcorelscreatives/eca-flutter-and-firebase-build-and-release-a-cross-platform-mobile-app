# Local service-appointment practice track

This coherent **in-memory Flutter simulation** supports stages 1–2 and the
reasoning exercises in stages 5–7. It is not Firebase, real authentication,
durable offline storage, OS permission handling, a delivered push, or a release
candidate. No account, project, credential, network API, paid service or device
is needed for unit/widget tests. All fixture data is synthetic.

## Setup and repeatable checks

Use Flutter stable 3.50.2 (Dart 3.14.2); keep `pubspec.lock`. From this folder:

```sh
flutter --version
flutter pub get                 # first setup downloads public dependencies
flutter analyze --no-pub --no-fatal-infos
flutter test --no-pub --concurrency=1
# After the first setup, cached dependencies allow the same tests offline:
flutter pub get --offline
flutter test --no-pub --concurrency=1
```

This source/test package intentionally does not ship generated Android/iOS/web
runners or signing files. For an optional local device preview, make a **new,
separate** workspace with `flutter create --empty --project-name course_appointments
appointments_preview`; copy `lib/`, `test/`, `pubspec.yaml` and `pubspec.lock`
there, run `flutter pub get`, then `flutter run -d <your-device-id>`.
Do not overwrite an existing Firebase project. No release build is part of this
practice track.

## One journey, observable outcomes

1. Continue as alex: Service visit and Follow-up call appear; Morgan's Sink repair
   does not. This is demo selection, **not authentication**.
2. Open Service visit. Enter whitespace and Queue draft: inline validation error;
   no pending proposal. Enter Revised visit and Queue draft: unsaved proposal with
   base 1. Sync draft: saved, revision 2. Back: list shows Revised visit.
3. Open it again; switch simulated connection off. Queue Phone proposal. Sync:
   offline; no revision change. Simulate other device edit, then reconnect.
   Reconnect refreshes the simulated server value but does not save the proposal.
   Sync: conflict; both last-known value and unsaved proposal remain visible.
4. Review the current revision; select Reviewed — rebase proposal. No write yet.
   Sync again: saved at the next revision. Alternatively Discard draft keeps the
   remote value. Another competing edit requires another review, not blind retry.
5. Sign out: visible cache and pending drafts clear. Continue as morgan: only Sink
   repair appears. Switching accounts while offline shows an empty cache.
6. Alerts off or simulated permission denied: preview blocked. Preference on AND
   allowed: generic in-app preview. Open rechecks choice, permission and session.
   Restart loses all state; preferences are account-scoped in memory only.

The tests assert these transitions. No stdout expectation substitutes for a test
exit code. Device layout, screen-reader behavior, platform integration and all
real Firebase SDK/rules behavior require separate evidence.

## Exercises and solution checks

- **Stage 1–2, lessons 6–13:** explain why the empty-state fixture is explicit;
  run `flutter test test/app_test.dart`. Reproduce the included widget test for Back without Queue:
  typed-but-not-queued text must not appear in the list. Solution hint: edit text,
  pageBack, and assert the unchanged title; do not mutate the fixture directly.
- **Stage 5, lessons 26–31:** predict each revision in the conflict journey before
  running it. Run `flutter test test/appointments_test.dart`. Solution: base 1,
  remote 2, conflict retains base 1; reviewed rebase 2; separate save 3.
  Why not auto-retry? It silently replaces competing intent.
- **Stage 6, lessons 32–37:** add a test that signs out and signs back into the same
  demo account before opening an old preview. Expected: blocked even when the
  preference remains on. Existing solution check: session test in
  `appointments_test.dart`; permission belongs to the device, choice to the account.
- **Stage 7, lessons 38–40:** inject a synthetic private string into an exception.
  Assert diagnostic output excludes it. Existing solution: diagnostics unit test.
  This says nothing about a delivered Crashlytics payload.

## Firebase track boundaries

Lesson 16/17 use `/appointments/{id}` with `ownerUid` and basic CRUD rules.
Lesson 18/19 intentionally use `/users/{uid}/appointments/{id}` with **read-only**
rules. Lesson 24/25 return to root `/appointments/{id}` with strict validation,
revision increments and a single immutable `photo.jpg`. Do not mix these rule
sets, fixtures or queries. See [Stage 4 emulator package](../firebase-stage4/README.md).
The local simulation does not validate any of those rules. Original cloud/device
examples remain references; running their deploy/configure/signing commands is
outside this offline track.

## Capstone evidence exercise — no release (lessons 44–49)

Make a handover table with columns **check**, **evidence**, **status** and **next
owner**. Record the tested Git revision, tool versions, test command/exit status,
and one synthetic scenario for each of conflict and blocked notification preview.
Then classify the following evidence before recommending a rollout:

| Evidence available | Worked decision |
|---|---|
| Offline unit/widget checks pass | Local behaviors verified; not Firebase or OS integration evidence |
| JavaScript syntax check passes | Rules test parses; emulator execution still unverified |
| No signed Android or iOS artifact; no real notification run | Release readiness not demonstrated; no rollout |
| New build later changes authorization or attachment handling | Re-run matching emulator checks; do not reuse the earlier PASS as current proof |

If a required check fails after a hypothetical rollout, the exercise response is
to halt the next wave, preserve evidence without raw customer data, assign an
owner, and validate a corrected candidate. Do not claim that this simulation
produced a signed build, store submission, production telemetry or rollback.

Toolchain note: Flutter 3.50.2 emits two informational deprecation notices for
`package:flutter/material.dart` (app and widget test). The course retains this
existing API for alignment; the documented analyzer command accepts informational
notices, not warnings/errors. A future Material package migration is separate
from this repair. Do not report the informational notices as zero findings.

Executable continuation: [offline capstone handover lab](../capstone-review/README.md)
provides the synthetic input pack, defective exercise, solution and negative checks
for the evidence-classification exercise above.
