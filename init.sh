#!/usr/bin/env bash
set -euo pipefail
for f in README.md AGENTS.md feature_list.json progress.md session-handoff.md docs/HarnessDoctor-architecture-v0.3.docx; do
  test -s "$f" || { echo "Missing or empty: $f" >&2; exit 1; }
done
python3 -m json.tool feature_list.json >/dev/null
unzip -t docs/HarnessDoctor-architecture-v0.3.docx >/dev/null
echo 'Repository bootstrap checks passed. No application tests exist yet.'
