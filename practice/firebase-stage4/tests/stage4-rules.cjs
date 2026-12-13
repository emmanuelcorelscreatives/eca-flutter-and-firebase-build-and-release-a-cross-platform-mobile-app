const assert = require('node:assert/strict');
const fs = require('node:fs');
const { initializeTestEnvironment, assertFails, assertSucceeds } = require('@firebase/rules-unit-testing');
const { doc, setDoc, getDoc, updateDoc, Timestamp } = require('firebase/firestore');
const { ref, uploadBytes, getBytes, listAll } = require('firebase/storage');

// Refuse non-loopback targets. This suite never uses a live Firebase project.
for (const key of ['FIRESTORE_EMULATOR_HOST', 'FIREBASE_STORAGE_EMULATOR_HOST']) {
  assert.match(process.env[key] || '', /^(127\.0\.0\.1|localhost):[0-9]+$/, `${key} must name a local emulator`);
}
const projectId = 'demo-stage4-review';
const bucket = `gs://${projectId}.appspot.com`;
const appointmentPath = 'appointments/appt-1';
const valid = {
  ownerUid: 'alice', title: 'Boiler check',
  startsAt: Timestamp.fromDate(new Date('2027-02-01T10:00:00Z')),
  revision: 0, attachmentPath: null,
};
// Synthetic bytes test metadata/size authorization, not JPEG decoding.
const image = Buffer.from([0xff, 0xd8, 0xff, 0xd9]);
const metadata = { contentType: 'image/jpeg' };
async function main() {
  const env = await initializeTestEnvironment({
    projectId,
    firestore: { rules: fs.readFileSync('firestore.rules', 'utf8') },
    storage: { rules: fs.readFileSync('storage.rules', 'utf8') },
  });
  try {
    await env.clearFirestore();
    await env.clearStorage();
    const alice = env.authenticatedContext('alice');
    const bob = env.authenticatedContext('bob');
    const guest = env.unauthenticatedContext();
    const a = doc(alice.firestore(), appointmentPath);
    await assertSucceeds(setDoc(a, valid));
    const invalidPath = 'appointments/invalid-1';
    await assertFails(setDoc(doc(alice.firestore(), invalidPath), {...valid, title: ''}));
    // Inspect fixture state, not a way for clients to read rejected writes.
    await env.withSecurityRulesDisabled(async (observer) => {
      const rejected = await getDoc(doc(observer.firestore(), invalidPath));
      assert.equal(rejected.exists(), false);
    });
    await assertFails(getDoc(doc(bob.firestore(), appointmentPath)));
    await assertFails(getDoc(doc(guest.firestore(), appointmentPath)));
    await assertFails(updateDoc(a, {ownerUid: 'bob', revision: 1}));
    await assertFails(updateDoc(a, {title: 'Stale revision', revision: 0}));
    await assertSucceeds(updateDoc(a, {title: 'Revised visit', revision: 1}));
    const objectPath = 'appointments/appt-1/photo.jpg';
    const own = ref(alice.storage(bucket), objectPath);
    const foreign = ref(bob.storage(bucket), objectPath);
    await assertFails(uploadBytes(foreign, image, metadata));
    await assertFails(uploadBytes(own, image, {contentType: 'image/png'}));
    await assertFails(uploadBytes(own, Buffer.alloc(0), metadata));
    await assertFails(uploadBytes(own, Buffer.alloc(2 * 1024 * 1024 + 1), metadata));
    await assertSucceeds(uploadBytes(own, image, metadata));
    assert.deepEqual(Buffer.from(await assertSucceeds(getBytes(own))), image);
    await assertFails(getBytes(foreign));
    await assertFails(uploadBytes(own, image, metadata)); // no replacement
    await assertFails(listAll(ref(alice.storage(bucket), 'appointments/appt-1')));
    await assertSucceeds(updateDoc(a, {attachmentPath: objectPath, revision: 2}));
    const stored = await assertSucceeds(getDoc(a));
    assert.equal(stored.data().revision, 2);
    assert.equal(stored.data().attachmentPath, objectPath);
    console.log('Stage 4 Firestore/Storage assertions completed successfully');
  } finally { await env.cleanup(); }
}
main().catch(error => { console.error(error); process.exitCode = 1; });
