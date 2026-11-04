#!/usr/bin/env python3
"""Run Godot suites in isolated user directories; script errors always fail CI."""
import argparse
import os
from pathlib import Path
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser()
parser.add_argument('--script', type=Path, help='Run a single suite (also useful to verify failure detection)')
args = parser.parse_args()
suites = [args.script] if args.script else sorted((ROOT / 'tests').glob('test_*.gd'))
if not suites:
    sys.exit('No test suites found')
failed = False
for suite in suites:
    with tempfile.TemporaryDirectory(prefix='cats-tests-') as directory:
        env = os.environ.copy()
        for kind in ('DATA', 'CACHE', 'CONFIG'):
            folder = Path(directory) / kind.lower()
            folder.mkdir()
            env[f'XDG_{kind}_HOME'] = str(folder)
        try:
            result = subprocess.run([os.environ.get('GODOT', 'godot'), '--headless', '--max-fps', '120', '--path', str(ROOT), '--script', str(suite.resolve())], cwd=ROOT, env=env, capture_output=True, text=True, timeout=120)
            output = result.stdout + result.stderr
            print(output, end='')
            ok = result.returncode == 0 and f'{suite.stem}: OK' in output and not any(token in output for token in ('SCRIPT ERROR:', 'ERROR:', 'Assertion failed'))
        except subprocess.TimeoutExpired:
            print(f'{suite.name}: timed out (possible assertion before quit)')
            ok = False
        print(f'{suite.name}: {"PASS" if ok else "FAIL"}', flush=True)
        failed |= not ok
sys.exit(1 if failed else 0)
