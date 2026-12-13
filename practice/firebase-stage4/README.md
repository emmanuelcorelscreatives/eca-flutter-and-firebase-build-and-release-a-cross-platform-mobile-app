# Stage 4 emulator-only rules workspace

These exact rule files are extracted from Lesson 24; tests replace the mismatched
Lesson 25 nested-path/PNG/listing example. No live Firebase project or release.
The project ID is `demo-stage4-review` everywhere. The test refuses missing or
non-loopback emulator host environment variables. Do not remove that guard.

Prerequisites on a separate learner workstation: supported Node, Java, Firebase
CLI and emulator binaries; npm dependencies `firebase`,
`@firebase/rules-unit-testing`, `firebase-tools`. Initial installation/downloads
need public internet; execution uses local emulators only. No `firebase login`,
`flutterfire configure` or `firebase deploy` is needed. There is deliberately no
claim of a verified dependency lock or executed emulator run in this package.

```sh
npm init -y
npm install --save-dev firebase @firebase/rules-unit-testing firebase-tools
# Confirm ports 18919 and 19199 are free; do not stop another owner's service.
npx firebase emulators:exec --only firestore,storage --project demo-stage4-review "node tests/stage4-rules.cjs"
```

If ports conflict, choose unused loopback ports in this private firebase.json;
emulators:exec exports the resulting host variables to the test process. Stop
only emulators you started. No listener was started by course repair.

Expected: all assertions complete, success line, exit 0. Denials must be real
permission-denied results, not network/Java errors. Coverage: valid create,
invalid title, cross-account/anonymous reads, owner mutation, stale revision,
valid revision update; foreign upload, wrong metadata, empty/oversize payload,
valid JPEG metadata, exact object read, foreign read, overwrite/list rejection,
then exact attachment link at revision 2. Storage rules only check metadata/size;
synthetic marker bytes are not proof of valid image decoding. A successful upload
is not an atomic Firestore attachment link. No cleanup is performed in live cloud.

Remaining checks: actual emulator execution including cross-service Firestore
lookup in Storage, dependency pinning, two-device SDK behavior, unexpected failure
recovery. `node --check` alone proves JavaScript syntax, not rules enforcement.
