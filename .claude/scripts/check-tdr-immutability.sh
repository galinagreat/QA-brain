#!/usr/bin/env bash
# Enforce TDR immutability — mechanizes the "do not edit an approved TDR" rule
# (CLAUDE.md; core/decisions/INDEX.md Lifecycle Rules) that is otherwise prose-only.
#
# Canonical status is resolved from core/decisions/INDEX.md, NOT from the TDR body.
# Protected (immutable) states: approved, superseded, deprecated.
# Proposed / template TDRs remain freely editable (a proposed TDR is a reworkable draft).
#
# The documented label-only status-sync exception (INDEX.md) legitimately edits an
# approved TDR body to mirror a registry status change. Allow it explicitly:
#     ALLOW_BDR_STATUS_SYNC=1 git commit ...
#
# Usage:
#   check-tdr-immutability.sh              # check staged changes (pre-commit)
#   check-tdr-immutability.sh <base>..<head>   # check a commit range (CI)
set -uo pipefail
cd "$(dirname "$0")/../.."

INDEX="core/decisions/INDEX.md"
PROTECTED_RE='^(approved|superseded|deprecated)$'
rc=0

if [ ! -f "$INDEX" ]; then
  echo "check-tdr-immutability: $INDEX not found — cannot resolve canonical TDR status." >&2
  exit 2
fi

resolve_status() {
  # $1 = TDR id (e.g. TDR-001); prints canonical status from the INDEX registry row.
  awk -F'|' -v id="$1" '
    { t=$2; gsub(/^[ \t]+|[ \t]+$/, "", t) }
    t == id { s=$5; gsub(/^[ \t]+|[ \t]+$/, "", s); print s; exit }
  ' "$INDEX"
}

if [ "$#" -ge 1 ]; then
  changes=$(git diff --name-status "$1" -- core/decisions/)
else
  changes=$(git diff --cached --name-status -- core/decisions/)
fi

[ -z "$changes" ] && exit 0

while IFS=$'\t' read -r st path _; do
  [ -z "${path:-}" ] && continue
  base=$(basename "$path")
  id=$(printf '%s' "$base" | grep -oE '^TDR-[0-9]+' || true)
  [ -z "$id" ] && continue           # INDEX.md, README, non-TDR files
  [ "$st" = "A" ] && continue        # a newly added TDR is fine
  bdr_status=$(resolve_status "$id")
  [ -z "$bdr_status" ] && { echo "WARN      $id — no status row in $INDEX; treating as unprotected"; continue; }
  if printf '%s' "$bdr_status" | grep -qE "$PROTECTED_RE"; then
    if [ "${ALLOW_BDR_STATUS_SYNC:-0}" = "1" ]; then
      echo "ALLOW     $id ($bdr_status) — change '$st' permitted under ALLOW_BDR_STATUS_SYNC (label-only status sync)"
    else
      echo "BLOCKED   $id is '$bdr_status' and immutable (core/decisions/INDEX.md) — change '$st' to $path is not allowed."
      echo "          Supersede it with a new TDR. If this is the documented label-only status sync,"
      echo "          re-run with ALLOW_BDR_STATUS_SYNC=1."
      rc=1
    fi
  else
    echo "OK        $id ($bdr_status) — editable"
  fi
done <<EOF
$changes
EOF

exit $rc
