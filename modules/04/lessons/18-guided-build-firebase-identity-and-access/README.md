# 18. Guided build: Firebase identity and access

[Course index](../../../../README.md)

## Learning objective

Connect test accounts to the app and protect appointment records.

## Materials

- [Read-only Firebase identity build — lib/main.dart](resources/01-Read-only-Firebase-identity-build-lib-main.dart.txt) — Runnable reference for the Firebase initialization, sign-in gate, owner-scoped appointment list, and sign-out behavior taught in this lesson.
- [Owner-scoped appointment reads — firestore.rules](resources/02-Owner-scoped-appointment-reads-firestore.rules.txt) — Complete rules file for this read-only integration build; use with the default Firestore database and matching record path.
- [Build sequence and test-data sheet](resources/03-Build-sequence-and-test-data-sheet.txt) — Practical setup sequence without storing test credentials in source control.
- [Firebase documentation grounding](resources/04-Firebase-documentation-grounding.txt) — Backstage source record for the Firebase connection, authentication, Firestore access, and rules deployment steps.

## Check your understanding

Your app now connects test identities to protected records.

## Next lesson

Next, attempt to cross the boundary between two test users.
