Flutter and Firebase: Build and Release a Cross-Platform Mobile App — Lesson 44: Acceptance review
Resource: acceptance_review.md
Purpose: Record requirement-by-requirement acceptance decisions against the student's actual app and earlier evidence.

# Acceptance review

App version or commit:
Reviewed build:
Test environment and rules version:
Platforms checked:

Decisions: supported = the identified result demonstrates this outcome for the stated version and platform; needs correction = an observed result contradicts the expected outcome; not evidenced = no adequate result has been inspected; limited = evidence supports only a narrower claim. Start with not evidenced. Replace it only after inspecting a result. Never enter credentials or private appointment or notification contents.

## Identity
| Check | Expected outcome | Evidence location | Observed outcome | Platform and environment | Decision | Follow-up |
|---|---|---|---|---|---|---|
| Signed-out launch | Private appointments remain hidden | | | | not evidenced | |
| Sign-in | Test account reaches its own appointments | | | | not evidenced | |
| Sign-out and return | Navigation does not reveal a private screen | | | | not evidenced | |
| Identity resolving or invalid | Private appointments remain hidden until identity is established | | | | not evidenced | |
| Account B reads account A's appointment | Direct request is denied | | | | not evidenced | |

## Appointment data
| Check | Expected outcome | Evidence location | Observed outcome | Platform and environment | Decision | Follow-up |
|---|---|---|---|---|---|---|
| Valid creation | Record can be saved and read again | | | | not evidenced | |
| Valid edit | Saved value is present on reread | | | | not evidenced | |
| Invalid record | Save is rejected and useful feedback appears | | | | not evidenced | |
| Unauthorized read | Direct request is denied | | | | not evidenced | |
| Unauthorized write | Request is denied | | | | not evidenced | |
| Optional attachment access and limits | Authorized action succeeds; unauthorized or over-limit action is denied | | | | not evidenced | Split into separate rows if attachments are used. |

## Offline behavior
| Check | Expected outcome | Evidence location | Observed outcome | Platform and environment | Decision | Follow-up |
|---|---|---|---|---|---|---|
| Cached reading | Available cached information is identifiable as local | | | | not evidenced | |
| Pending edit | An offline edit is visibly pending | | | | not evidenced | |
| Reconnected confirmation | The outcome is visibly distinguishable from a pending edit | | | | not evidenced | |
| Interrupted-edit recovery | Result after reconnection is visible without silent loss | | | | not evidenced | |
| Competing-edit outcome | Observed result and communication match the app's chosen policy | | | | not evidenced | |

## Notifications
| Check | Expected outcome | Evidence location | Observed outcome | Platform and method | Decision | Follow-up |
|---|---|---|---|---|---|---|
| Permission declined | Core appointment journey remains usable | | | | not evidenced | |
| Foreground controlled message | App shows the intended foreground behavior | | | | not evidenced | |
| Background controlled message | Observed behavior matches the stated case | | | | not evidenced | |
| Opened-notification destination | Destination respects the current account state | | | | not evidenced | |
| Private notification preview | Preview contains no private appointment details | | | | not evidenced | |

Final review: For each supported row, identify the actual result, app version, environment, and tested platform. Keep a simulation labeled as a simulation. Keep Android and iOS decisions separate where their evidence differs.

Verified course plan date: 2026-11-04