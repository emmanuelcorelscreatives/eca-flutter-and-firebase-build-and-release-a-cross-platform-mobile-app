# Offline mobile capstone handover lab — lessons 44–49

**Gap closed:** turn the capstone's blank evidence templates into a repeatable
review exercise with inputs, a deliberately defective handover, a corrected
solution, exact expected decisions, and executable negative checks. This is
package-review practice, not a native build or real independent app assessment.

## Setup (no downloads)

Use installed Python 3.9+ (standard library only; no pip/npm/pub install). From
this directory, run:

```sh
python3 -m unittest discover -s tests -v
python3 review.py exercise.json  # EXPECT exit 2: deliberately defective
python3 review.py solution.json  # EXPECT exit 0: valid TRAINING package only
```

No Firebase, network, credentials, device, emulator, service or release is used.
Tests create temporary copies and never mutate the supplied fixtures. Paths are
relative to `fixtures/` unless `--root YOUR_PRIVATE_COPY` is supplied. Do not pass
untrusted packages to this simple teaching checker: it is not a hostile archive
sandbox, signature verifier or production evidence auditor.

## Inputs

- `fixtures/receipts/*.json`: three **authored synthetic training receipts** for
  required-title validation, stale offline edits, and denied notification preview.
  The expected/observed values are worked fixture inputs, **not execution receipts**.
- `source_commit`: the earlier saved mobile app source revision
  `db4afe12f0a2358d54a23a01556080531ccaef29`, shared by all fixtures. It identifies
  the teaching behavior, not a native artifact or execution at the newer lab commit.
- `exercise.json`: intentionally claims release ready, uses an incorrect receipt
  SHA-256, and labels a simulated result as generic PASS.
- `solution.json`: corrects those three defects; six backend/native prerequisites
  stay NOT_RUN with accountable next roles. Do not fill them with invented PASS.

## Exercise

1. Before running, predict the three problems in `exercise.json`. Compare the
   referenced receipt bytes, scope, and source revision; do not merely trust a
   filename or a printed success line.
2. Run the exercise checker. Expected codes, order: `RELEASE_CLAIM`, `HASH`,
   `LOCAL_STATUS`. Package status REVISE, release readiness NOT_DEMONSTRATED,
   exit 2. This failure is the intended learner input, not a tool failure.
3. Copy fixtures into a new private directory, preserving `receipts/`. Repair only
   `release_ready`, the edit-validation receipt hash, and offline-conflict status.
   Compute the hash from bytes with Python `hashlib.sha256(path.read_bytes())`;
   never hash a guessed description or remove a failing row.
4. Run `python3 review.py --root YOUR_PRIVATE_COPY exercise.json` again. Expected:
   VALID_TRAINING_PACKAGE, three fixture checks, six open prerequisites, no
   problems, exit 0. Release readiness remains NOT_DEMONSTRATED.
5. Change a receipt's source revision without changing the manifest, recompute its
   hash honestly and rerun: STALE_SOURCE, exit 2. A matching hash is not sufficient
   evidence if its context is stale. Restore the input before continuing.
6. Try claiming Firebase or native permissions PASS: NATIVE_CLAIM, exit 2. A local
   demo account test is not a server authorization test or an OS permission check.

## Worked solution and expected results

`solution.json` sets `release_ready` false, records the real fixture file hash,
and uses `FIXTURE_PASS` for each simulated check. The local source exercise is:
whitespace rejected and prior value retained; base revision 1 versus remote 2
conflicts, explicit reviewed save advances to 3; denied permission blocks preview
without disabling core appointment use. Open prerequisites are:

1. `firebase_rules`: actual owner/foreign/anonymous emulator checks for the matching
   stage rules; requires separately authorized Java/emulator setup and cached SDKs.
2. `restart_persistence`: durable state/restart testing; current app is memory-only,
   so queued drafts are intentionally lost on process restart.
3. `native_permissions`: real OS prompt/deny/settings-revocation behavior.
4. `android_device`: native runner/toolchain and actual target integration journey.
5. `ios_device`: macOS, Xcode, runner, target and integration journey.
6. `signing_and_rollout`: authorized artifact/signing, compatibility/recovery and
   platform-specific release review. No real rollout is performed in this lab.

All six are NOT_RUN, not failed tests, and not permission to install or provision
anything. The result is a reviewable **training handover**, never release approval.

## Worked reviewer handover (lessons 44–49)

| Check | Expected local observation | Evidence category | Decision / next role |
|---|---|---|---|
| Required title | Whitespace is rejected; the previous title remains | Layout-independent Flutter widget check | Keep local validation; mobile reviewer still checks the actual target layout |
| Competing offline edit | Base 1 proposal is retained at remote revision 2; deliberate review plus a separate sync saves revision 3 | In-memory Flutter unit check | No claim about Firebase persistence; backend reviewer checks real conflict/restart behavior |
| Denied preview | No preview appears; same account may still edit an appointment | Simulation only | Native reviewer checks OS permission and delivery separately |
| Owner access | Demo account B does not see account A's records | Local UI/model only | Backend reviewer must run the matching emulator matrix; not proof of authorization |

**Support/privacy statement:** “This training app uses synthetic records in
memory. Restart clears the simulation; sign-out clears its visible cache and
pending drafts. Notification previews are optional, generic and never sent to a
device. For help, use your course support channel and share only synthetic steps,
expected/observed outcomes and the source revision.” Do not publish invented
support addresses, deletion guarantees or real customer data.

**Rollout/recovery decision:** no pilot or rollout. If a future authorized build
had shown data loss or a permission mismatch, the delivery owner would stop the
next wave, preserve sanitized evidence and identify the affected revision; the
app/backend owners would check cross-version compatibility before proposing any
rollback. Resume only after corrected and unchanged controls pass on the specific
platform. This is a decision exercise, not an executed rollback or incident.

## Reproduce actual local app checks (optional if cached Flutter is available)

From `../appointments/`, with the already-cached Flutter 3.50.2 SDK and existing
package configuration for this checkout, run `flutter test --no-pub
--concurrency=1`. If the cache or package configuration is absent, stop and record
BLOCKED; do not download or install anything in this lab. The tests check the
local model and widget outcomes. Record the actual command, source revision and
exit separately from the authored JSON fixtures. The fixture results remain
fixture results even after the Flutter suite passes.

## Checks and limits

The 12 standard-library tests cover the solution and exact defective input,
stale context, missing/duplicate coverage, unsupported native claims, traversal,
absolute/symlink escapes, missing receipts/owners, byte tampering, changed observed
results, malformed JSON and CLI exit status. Passing validates these local
contracts only. A syntactically valid forged receipt can still lie; hashes bind
bytes, not truth. The schema intentionally accepts training fixtures only.

Actual mobile behavior is checked separately by the cached Flutter suite under
`../appointments/test/`. Do not relabel these fixtures as those test receipts.
Do not attach unrelated evidence to a source revision or replace old failures.
