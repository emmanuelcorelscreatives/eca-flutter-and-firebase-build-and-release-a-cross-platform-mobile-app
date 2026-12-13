#!/usr/bin/env python3
"""Offline handover exercise validator. Standard library; never builds/releases."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import sys

LOCAL = ('edit_validation', 'offline_conflict', 'notification_choice')
NATIVE = (
    'firebase_rules', 'restart_persistence', 'native_permissions',
    'android_device', 'ios_device', 'signing_and_rollout',
)


def review(root, manifest_name):
    root = Path(root).resolve()
    problems = []

    def issue(code, detail):
        problems.append({'code': code, 'detail': detail})

    def local_path(name):
        if not isinstance(name, str) or not name or Path(name).is_absolute():
            raise ValueError('expected a relative package path')
        path = root / name
        # Reject traversal even when it would happen to resolve back inside.
        if '..' in Path(name).parts:
            raise ValueError('parent traversal is not allowed')
        if not path.resolve().is_relative_to(root):
            raise ValueError('path resolves outside the package')
        return path

    result = {
        'package_status': 'REVISE',
        'release_readiness': 'NOT_DEMONSTRATED',
        'evidence_classification': 'TRAINING_FIXTURE_ONLY',
        'fixture_local_checks': [],
        'open_prerequisites': list(NATIVE),
        'problems': problems,
    }
    try:
        manifest = json.loads(local_path(manifest_name).read_text(encoding='utf-8'))
        if not isinstance(manifest, dict):
            raise ValueError('manifest must be an object')
    except (OSError, ValueError) as error:
        issue('MANIFEST', str(error))
        return result

    if manifest.get('schema') != 1:
        issue('SCHEMA', 'expected schema 1')
    if manifest.get('classification') != 'training_fixture':
        issue('CLASSIFICATION', 'this exercise accepts training fixtures only, not production evidence')
    revision = manifest.get('source_commit')
    if not isinstance(revision, str) or re.fullmatch(r'[0-9a-f]{40}', revision) is None:
        issue('SOURCE_PIN', 'source_commit must be a full lowercase Git SHA')
    if manifest.get('release_ready') is not False:
        issue('RELEASE_CLAIM', 'fixture-only evidence cannot establish release readiness')

    rows = manifest.get('checks')
    if not isinstance(rows, list):
        issue('CHECKS', 'checks must be a list')
        return result
    seen = set()
    for row in rows:
        if not isinstance(row, dict):
            issue('CHECK', 'each check must be an object')
            continue
        check = row.get('id')
        if not isinstance(check, str) or check not in LOCAL + NATIVE:
            issue('CHECK_ID', 'unrecognized or missing check id')
            continue
        if check in seen:
            issue('DUPLICATE', check)
            continue
        seen.add(check)
        if not isinstance(row.get('next_owner'), str) or not row['next_owner'].strip():
            issue('OWNER', check + ' requires an accountable next role')
        if check in NATIVE:
            if row.get('status') != 'NOT_RUN':
                issue('NATIVE_CLAIM', check + ' must remain NOT_RUN in this offline exercise')
            continue
        if row.get('status') != 'FIXTURE_PASS':
            issue('LOCAL_STATUS', check + ' must be explicitly labeled FIXTURE_PASS')
        try:
            raw = local_path(row.get('receipt')).read_bytes()
            digest = hashlib.sha256(raw).hexdigest()
            if row.get('sha256') != digest:
                issue('HASH', check + ' receipt bytes do not match the manifest')
            receipt = json.loads(raw)
            if not isinstance(receipt, dict):
                raise ValueError('receipt must be an object')
        except (OSError, ValueError, TypeError) as error:
            issue('RECEIPT', check + ': ' + str(error))
            continue
        if receipt.get('classification') != 'training_fixture':
            issue('RECEIPT_CLASSIFICATION', check)
        if receipt.get('id') != check:
            issue('RECEIPT_ID', check)
        if receipt.get('source_commit') != revision:
            issue('STALE_SOURCE', check + ' receipt revision differs from manifest')
        if receipt.get('scope') != 'in_memory_simulation':
            issue('SCOPE', check + ' must not imply native or Firebase verification')
        expected, observed = receipt.get('expected'), receipt.get('observed')
        if not isinstance(expected, str) or not expected.strip() or expected != observed:
            issue('OBSERVATION', check + ' requires identical nonempty expected/observed fixture values')
        result['fixture_local_checks'].append(check)
    for check in LOCAL + NATIVE:
        if check not in seen:
            issue('MISSING', check)
    if not problems:
        result['package_status'] = 'VALID_TRAINING_PACKAGE'
    return result


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root', type=Path, default=Path(__file__).parent / 'fixtures')
    parser.add_argument('manifest', help='relative manifest filename within root')
    args = parser.parse_args(argv)
    report = review(args.root, args.manifest)
    print(json.dumps(report, indent=2, sort_keys=True))
    return 0 if report['package_status'] == 'VALID_TRAINING_PACKAGE' else 2


if __name__ == '__main__':
    sys.exit(main())
