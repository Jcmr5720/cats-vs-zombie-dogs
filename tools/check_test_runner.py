#!/usr/bin/env python3
"""Ensure a Godot assertion cannot be reported as a successful suite."""
from pathlib import Path
import subprocess
import sys
import tempfile
root = Path(__file__).resolve().parents[1]
with tempfile.TemporaryDirectory(prefix='cats-negative-') as directory:
    suite = Path(directory) / 'test_negative.gd'
    suite.write_text('extends SceneTree\nfunc _init():\n print("test_negative: OK")\n call_deferred("fail")\n call_deferred("quit", 0)\nfunc fail():\n assert(false, "Intentional runner failure control")\n')
    result = subprocess.run([sys.executable, str(root / 'tools/test.py'), '--script', str(suite)], capture_output=True, text=True)
    assert 'Assertion failed' in result.stdout, result.stdout
    assert result.returncode == 1, result.stdout
print('Negative runner control: PASS')
