# Third-party skills policy

External skills are useful but must be treated as untrusted until reviewed.

## Required review

- Read `SKILL.md`.
- Read scripts/hooks.
- Check network access.
- Check file write behavior.
- Check whether it asks to read `.env`, SSH keys, tokens, browser cookies.
- Check license.
- Pin commit/tag.
- Add wrapper skill if accepted.
- Add record to `manifests/external-skills.lock.json`.

## Never auto-install

Do not auto-install skills from marketplaces or GitHub during coding tasks without review.
