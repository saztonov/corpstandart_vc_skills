#!/usr/bin/env python3
"""
Vendor external skills from pinned GitHub commits.

Usage:
  python scripts/vendor_external_skills.py

Requirements:
  - git available in PATH
  - pinned_commit filled in manifests/external-skills.lock.json

This script intentionally refuses to download skills with empty pinned_commit.
"""

from __future__ import annotations

import json
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LOCK = ROOT / "manifests" / "external-skills.lock.json"
VENDOR = ROOT / "vendor" / "external"

def run(cmd: list[str], cwd: Path | None = None) -> None:
    print("+", " ".join(cmd))
    subprocess.run(cmd, cwd=cwd, check=True)

def copy_path(src: Path, dst: Path) -> bool:
    if not src.exists():
        return False
    if dst.exists():
        if dst.is_dir():
            shutil.rmtree(dst)
        else:
            dst.unlink()
    if src.is_dir():
        shutil.copytree(src, dst)
    else:
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(src, dst)
    return True

def main() -> int:
    data = json.loads(LOCK.read_text(encoding="utf-8"))
    VENDOR.mkdir(parents=True, exist_ok=True)

    for item in data.get("skills", []):
        name = item["name"]
        commit = item.get("pinned_commit", "").strip()
        source = item.get("source", "").strip()
        include_paths = item.get("include_paths", [])

        if item.get("status", "").startswith("quarantine"):
            print(f"SKIP quarantine: {name}")
            continue

        if not commit:
            print(f"SKIP no pinned_commit: {name}")
            continue

        if not source.startswith("https://github.com/"):
            print(f"SKIP unsupported source: {name} {source}")
            continue

        dest = VENDOR / name
        tmp = ROOT / ".tmp_vendor" / name
        if tmp.exists():
            shutil.rmtree(tmp)
        tmp.parent.mkdir(exist_ok=True)

        run(["git", "clone", "--no-checkout", source, str(tmp)])
        run(["git", "checkout", commit], cwd=tmp)

        source_json = {
            "name": name,
            "source": source,
            "pinned_commit": commit,
            "include_paths": include_paths,
            "status": item.get("status"),
            "wrapper": item.get("wrapper"),
        }

        if dest.exists():
            shutil.rmtree(dest)
        dest.mkdir(parents=True)

        included = []
        missing = []
        for rel in include_paths:
            src = tmp / rel
            if copy_path(src, dest / rel):
                included.append(rel)
            else:
                missing.append(rel)

        (dest / "SOURCE.json").write_text(json.dumps(source_json | {"included": included, "missing": missing}, indent=2, ensure_ascii=False), encoding="utf-8")
        (dest / "SECURITY_REVIEW.md").write_text(f"""# {name}

Status: {item.get('status')}

Source: {source}
Commit: {commit}
Wrapper: {item.get('wrapper')}

## Included paths

{chr(10).join('- ' + p for p in included) or '- none'}

## Missing paths

{chr(10).join('- ' + p for p in missing) or '- none'}

## Required manual review after vendoring

- Review all `SKILL.md`.
- Review scripts/hooks.
- Search for `.env`, SSH keys, tokens, cookies.
- Search for `curl`, `wget`, `eval`, `sudo`, `rm -rf`, `docker`, `git push`.
- Confirm no production credentials are used.
- Confirm corporate wrapper is installed.
""", encoding="utf-8")

        print(f"Vendored {name}: {len(included)} paths, {len(missing)} missing")

    shutil.rmtree(ROOT / ".tmp_vendor", ignore_errors=True)
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
