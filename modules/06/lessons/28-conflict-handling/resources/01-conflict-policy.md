Flutter and Firebase: Build and Release a Cross-Platform Mobile App — Lesson 28: Conflict handling
Resource: conflict-policy.md
Purpose: Copyable decision record for competing edits to one appointment.

# Appointment conflict policy

Scope: one appointment document, edited on two devices signed in to its owner’s account. Authorization is a separate requirement.

## Controlled example
Initial server: 9:00 a.m.; revision 12
Phone proposal: 10:30 a.m.; base revision 12
Tablet proposal: 11:00 a.m.; base revision 12
After phone save: server 10:30 a.m.; revision 13
Tablet draft remains: 11:00 a.m.; base revision 12

## Options considered
- Last write wins: later accepted write supplies the value; earlier intent may be unseen.
- Automatic merge: requires a safe rule for combining changed fields; two proposed times cannot both be the time.
- Chosen: compare the editor’s base revision with the current revision; on mismatch, do not save and request review.

## Decision rule
Each edit carries its original base revision.
Atomic decision: current revision equals base revision: save proposed fields and increment revision by one; otherwise: conflict, no appointment write.
On conflict: return current server appointment; retain the editor’s unsaved proposal.
Other save failure: report separately from a revision conflict.

## Worked results
Phone: base 12, current 12 -> accept 10:30 a.m.; server revision 13.
Tablet: base 12, current 13 -> conflict; no appointment write.
Server after tablet attempt: 10:30 a.m.; revision 13.
Tablet editor: 11:00 a.m. remains an unsaved proposal.

## Example feedback after conflict
This appointment changed while you were editing.
Saved time: 10:30 a.m.
Your unsaved time: 11:00 a.m.
Review changes
A deliberate new edit follows review; a conflict never silently retries or clears the proposal.

## Checks and trade-off
Tablet after reviewing revision 13: base 13, current 13 -> accept 11:00 a.m.; revision 14.
Different-field edits from the same older revision still conflict under this document-level rule.
Trade-off: some compatible changes require review; accepted edits are not silently replaced.

## Boundaries
All appointment writers must use the revision rule.
Authorization still applies; a matching revision does not grant access.
Deleted appointment, denied access, and unsuccessful request are separate from revision conflict.
Without a completed online comparison, do not call the proposal server-confirmed.

Verified course plan date: 2026-11-04