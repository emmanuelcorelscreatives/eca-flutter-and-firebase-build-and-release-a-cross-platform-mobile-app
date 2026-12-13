# 40. Crash diagnostics

[Course index](../../../../README.md)

## Learning objective

Capture actionable app errors while excluding sensitive appointment and identity payloads.

## Materials

- [Controlled Crashlytics demonstration](resources/01-Controlled-Crashlytics-demonstration.txt) — Reproduce a caught, non-fatal save failure using synthetic data in an existing Firebase-configured Flutter mobile project.
- [Safe diagnostic transformation test](resources/02-Safe-diagnostic-transformation-test.txt) — Check that the approved summary does not reproduce synthetic private values from an exception.
- [Diagnostic evidence review](resources/03-Diagnostic-evidence-review.txt) — Preserve only reviewed, useful evidence and state the limits of the observation.
- [Implementation references](resources/04-Implementation-references.txt) — Source grounding for the diagnostic workflow and its limits.

## Check your understanding

Failures can be investigated without exposing private records.

## Next lesson

Next, prepare the platform-specific build and signing record.
