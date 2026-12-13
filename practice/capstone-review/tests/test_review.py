import copy
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from review import review

FIXTURES = Path(__file__).resolve().parents[1] / 'fixtures'


class ReviewTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        (self.root / 'receipts').mkdir()
        for source in FIXTURES.glob('receipts/*.json'):
            (self.root / 'receipts' / source.name).write_bytes(source.read_bytes())
        self.manifest = json.loads((FIXTURES / 'solution.json').read_text())

    def run_case(self):
        (self.root / 'case.json').write_text(json.dumps(self.manifest))
        return review(self.root, 'case.json')

    def codes(self):
        return {p['code'] for p in self.run_case()['problems']}

    def test_solution_is_valid_but_never_release_ready(self):
        result = self.run_case()
        self.assertEqual(result['package_status'], 'VALID_TRAINING_PACKAGE')
        self.assertEqual(result['release_readiness'], 'NOT_DEMONSTRATED')
        self.assertEqual(len(result['fixture_local_checks']), 3)
        self.assertEqual(len(result['open_prerequisites']), 6)

    def test_exercise_exactly_three_defects(self):
        result = review(FIXTURES, 'exercise.json')
        self.assertEqual({p['code'] for p in result['problems']},
                         {'RELEASE_CLAIM', 'HASH', 'LOCAL_STATUS'})

    def test_stale_receipt_revision(self):
        self.manifest['source_commit'] = 'a' * 40
        self.assertIn('STALE_SOURCE', self.codes())

    def test_missing_native_and_duplicate_local(self):
        self.manifest['checks'].pop()
        self.manifest['checks'].append(copy.deepcopy(self.manifest['checks'][0]))
        self.assertEqual(self.codes(), {'MISSING', 'DUPLICATE'})

    def test_cannot_infer_firebase_from_local_pass(self):
        self.manifest['checks'][3]['status'] = 'PASS'
        self.assertIn('NATIVE_CLAIM', self.codes())

    def test_relative_traversal_and_absolute_paths(self):
        for path in ['../private.json', str((self.root / 'receipts/edit_validation.json').resolve())]:
            with self.subTest(path=path):
                self.manifest['checks'][0]['receipt'] = path
                self.assertIn('RECEIPT', self.codes())

    def test_symlink_escape(self):
        with tempfile.TemporaryDirectory() as outside:
            target = Path(outside) / 'foreign.json'
            target.write_text('{}')
            (self.root / 'outside.json').symlink_to(target)
            self.manifest['checks'][0]['receipt'] = 'outside.json'
            self.assertIn('RECEIPT', self.codes())

    def test_missing_receipt_and_owner(self):
        self.manifest['checks'][0]['receipt'] = 'absent.json'
        self.manifest['checks'][0]['next_owner'] = ' '
        self.assertEqual(self.codes(), {'RECEIPT', 'OWNER'})

    def test_byte_tamper_rejected_even_if_json_still_parses(self):
        path = self.root / self.manifest['checks'][0]['receipt']
        path.write_bytes(path.read_bytes() + b'\n')
        self.assertIn('HASH', self.codes())

    def test_observation_mismatch_with_honest_rehash(self):
        row = self.manifest['checks'][0]
        path = self.root / row['receipt']
        data = json.loads(path.read_text())
        data['observed'] = 'Whitespace accepted'
        path.write_text(json.dumps(data))
        row['sha256'] = hashlib.sha256(path.read_bytes()).hexdigest()
        self.assertIn('OBSERVATION', self.codes())

    def test_malformed_manifest_and_receipt_fail_closed(self):
        (self.root / 'broken.json').write_text('{')
        self.assertEqual(review(self.root, 'broken.json')['problems'][0]['code'], 'MANIFEST')
        self.manifest['checks'][0]['receipt'] = 'broken.json'
        self.assertIn('RECEIPT', self.codes())

    def test_cli_exit_codes(self):
        script = str(Path(__file__).resolve().parents[1] / 'review.py')
        for name, expected in [('solution.json', 0), ('exercise.json', 2), ('absent.json', 2)]:
            done = subprocess.run([sys.executable, script, '--root', str(FIXTURES), name],
                                  capture_output=True, text=True)
            self.assertEqual(done.returncode, expected)
            self.assertEqual(json.loads(done.stdout)['release_readiness'], 'NOT_DEMONSTRATED')


if __name__ == '__main__':
    unittest.main()
