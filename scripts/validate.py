from pathlib import Path
import json, sys

root = Path(__file__).resolve().parents[1]
manifest = json.loads((root / "manifests" / "skills.manifest.json").read_text(encoding="utf-8"))
errors = []

for item in manifest["skills"]:
    p = root / "dist" / "skills" / item["name"] / "SKILL.md"
    if not p.exists():
        errors.append(f"missing {p}")
        continue
    text = p.read_text(encoding="utf-8")
    if "name:" not in text.split("---", 2)[1]:
        errors.append(f"{p}: missing name")
    if "description:" not in text.split("---", 2)[1]:
        errors.append(f"{p}: missing description")
    if "production .env" in text.lower() and "не" not in text.lower():
        errors.append(f"{p}: suspicious env wording")

if errors:
    print("\n".join(errors))
    sys.exit(1)

print(f"OK: {len(manifest['skills'])} skills")
