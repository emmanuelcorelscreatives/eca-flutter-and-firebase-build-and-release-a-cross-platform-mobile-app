Flutter and Firebase: Build and Release a Cross-Platform Mobile App — Lesson 47: Recovery
Resource: release_recovery.md
Purpose: A fillable failed-release response record for the worked appointment-app incident.

# Failed-release response

Affected release: 1.8.0
Last known-good release: 1.7.4
Incident time: [confirm]
Affected platforms: [confirm separately]
Observed symptom and counts: [confirm; use no private appointment data]

## Incident
Decision owner: release lead [assign name and contact]
Mobile engineer: [assign]
Data owner: [assign]
Support contact: [assign]
Evidence: [version, platform, symptom, synthetic or redacted example, restricted evidence location]
Goal: contain distribution; preserve records; restore reliable viewing and saving for installed versions.

## Containment
Android staged rollout: release lead records whether Google Play Console > Production > Releases > Manage rollout > Halt rollout was performed, by whom and when. Already-installed builds remain installed.
iOS phased release: release lead records whether App Store Connect > Pause Phased Release was performed, by whom and when. Manual downloads remain possible.
Android state and time: [record]
iOS state and time: [record]
Unsafe-write control: [identify an implemented, tested, authorized control or a corrective release; otherwise record continuing exposure]
Remaining installed-version impact: [record]

## Data inventory
scheduledAt only: [authorized count]
startAt only: [authorized count]
Both fields: [authorized count]
Same instant and timestamp type: [verify]
First 1.8.0 write: [verify]
New incompatible writes still arriving: [verify]
Other readers, services, or rules using either field: [verify]
Evidence location and access owner: [record without customer content]

## Compatibility: scenario expectations, pending tests
| Installed app | scheduledAt only | startAt only | New write |
| --- | --- | --- | --- |
| 1.7.4 | Expected readable | Unsafe until checked or repaired | scheduledAt |
| 1.8.0 | Unsafe until fixed | Expected readable | startAt |
| Corrective build | Must test | Must test | Proposed: both, same timestamp |
Test evidence for each relevant version and document shape: [record]

## Recovery decision
Do not assume distributing 1.7.4 repairs startAt-only documents or downgrades installed 1.8.0 clients.
Candidate fix: read startAt when present, otherwise scheduledAt; during compatibility period write both with the same timestamp. Test before approval.
Older-client gate: verify and repair affected startAt-only records where safe; stop or account for continuing incompatible writes.
Chosen route, decision owner, time, evidence, and remaining impact: [record]

## Data repair gate
Scope: [exact affected records identified by authorized check]
Preconditions: [same timestamp meaning and type; originals preserved; synthetic-copy test passed]
Disagreement between fields: stop and investigate; do not overwrite either field automatically.
Approval and repair identifier: [record]
Expected and observed changes: [record]
Check for continuing startAt-only writes: [record]
Do not restore an older whole-database state without assessing legitimate later changes.

## Verification and communication
Versions: 1.7.4, 1.8.0, and corrective build where relevant.
Documents: scheduledAt only, startAt only, both; synthetic test records.
Journey: sign in, view, create, edit, relaunch; verify appointment time and persistence.
Data: compare authorized counts and field shapes before and after repair; confirm account access protection.
Platform containment and installed-version impact: [record separately]
Support update: [observed symptom, affected versions, tested safe user action, next update time]
Stop: lost appointment time, unexpected repair, or continuing incompatible writes. Halt the affected operation and return the decision to the release lead.

## Decision record
Approved version for renewed distribution: [after verification]
Remaining affected population: [verify]
Monitoring owner: [assign]
Decision owner and time: [record]
Evidence location: [restricted release record]

Verified course plan date: 2026-11-04