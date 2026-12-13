# 23. Storage

[Course index](../../../../README.md)

## Learning objective

Constrain optional appointment attachments by size and authorized access.

## Materials

- [storage.rules](resources/01-storage.rules.txt) — Storage rule for the single optional text attachment used in the lesson. Integrate this match into an existing ruleset rather than removing unrelated protected paths; review other matching rules for broader grants.
- [attachment_demo.dart](resources/02-attachment_demo.dart.txt) — Development-only Flutter panel for an existing appointment ID. Run the unauthorized upload before the owner's successful upload so the first denial tests ownership rather than the no-overwrite condition.
- [Attachment check order](resources/03-Attachment-check-order.txt) — Keep the manual requests meaningful and avoid mistaking a blocked overwrite for an ownership test.

## Check your understanding

Attachments have a defined size boundary and access path.

## Next lesson

Next, assemble the cloud record and attachment journey.
