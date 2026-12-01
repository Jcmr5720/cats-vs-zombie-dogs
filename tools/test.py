#!/usr/bin/env python3
"""Run suites sequentially with isolated project names and writable paths."""
import argparse
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile
import uuid

ROOT = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser()
parser.add_argument("--script", type=Path, help="Run one suite (including the negative control)")
args = parser.parse_args()
suites = [args.script.resolve()] if args.script else sorted((ROOT / "tests").glob("test_*.gd"))
if not suites:
    sys.exit("No test suites found")
if not (ROOT / ".godot").is_dir():
    sys.exit("Import the project with Godot before running tests.")

failed = False
for suite in suites:
    with tempfile.TemporaryDirectory(prefix="cats-tests-") as directory:
        scratch = Path(directory)
        project = scratch / "project"
        project.mkdir()
        # Godot derives user:// from the project name. Use a unique name even
        # on platforms that do not honor XDG or APPDATA overrides.
        for name in ("assets", "data", "scenes", "scripts", "tests", "translations", ".godot"):
            shutil.copytree(ROOT / name, project / name)
        shutil.copy2(ROOT / "icon.svg", project / "icon.svg")
        config = (ROOT / "project.godot").read_text(encoding="utf-8")
        unique_name = f"CatsVsZombieDogs-tests-{uuid.uuid4().hex}"
        config, substitutions = re.subn(
            r'^config/name="[^"]+"$', f'config/name="{unique_name}"', config, flags=re.M
        )
        if substitutions != 1:
            sys.exit("Could not isolate Godot's user-data directory; stopping.")
        (project / "project.godot").write_text(config, encoding="utf-8")
        env = os.environ.copy()
        for kind in ("DATA", "CACHE", "CONFIG"):
            folder = scratch / kind.lower()
            folder.mkdir()
            env[f"XDG_{kind}_HOME"] = str(folder)
        if os.name == "nt":
            env["APPDATA"] = str(scratch / "data")
            env["LOCALAPPDATA"] = str(scratch / "cache")
        try:
            relative = suite.relative_to(ROOT)
            target = project / relative
        except ValueError:
            target = suite
        try:
            result = subprocess.run(
                [os.environ.get("GODOT", "godot"), "--headless", "--max-fps", "120",
                 "--path", str(project), "--script", str(target)],
                cwd=project, env=env, capture_output=True, text=True, timeout=120,
            )
            output = result.stdout + result.stderr
            print(output, end="")
            ok = (
                result.returncode == 0 and f"{suite.stem}: OK" in output
                and not any(token in output for token in ("SCRIPT ERROR:", "ERROR:", "Assertion failed"))
            )
        except subprocess.TimeoutExpired:
            print(f"{suite.name}: timed out (possible assertion before quit)")
            ok = False
        print(f"{suite.name}: {'PASS' if ok else 'FAIL'}", flush=True)
        failed |= not ok
sys.exit(1 if failed else 0)
