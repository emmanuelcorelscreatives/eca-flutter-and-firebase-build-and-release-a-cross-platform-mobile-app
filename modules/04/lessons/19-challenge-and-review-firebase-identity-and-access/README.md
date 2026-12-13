# 19. Challenge and review: Firebase identity and access

[Course index](../../../../README.md)

## Learning objective

Prove that one test user cannot access another user’s private records.

## Materials

- [tests/owner-access.test.mjs](resources/01-tests-owner-access.test.mjs.txt) — Runnable direct Firestore Rules test using two controlled identities and existing synthetic documents.
- [Local test commands](resources/02-Local-test-commands.txt) — Install test dependencies, run the direct rules check, and start the app’s local test services.
- [Temporary Flutter access check](resources/03-Temporary-Flutter-access-check.txt) — Make a server-only foreign-document request from a signed-in debug app screen; remove it afterward.
- [access-review.txt](resources/04-access-review.txt) — Retain reproducible access evidence without passwords or private appointment contents.
- [Firebase source checks](resources/05-Firebase-source-checks.txt) — Source record for the demonstrated security and testing behavior.

## Check your understanding

Cross-user denial has been checked at the access boundary.

## Next lesson

Next, shape the cloud records the app will create and query.
