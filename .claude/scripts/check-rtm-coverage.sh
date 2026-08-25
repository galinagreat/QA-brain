#!/usr/bin/env bash
# RTM coverage check — turns the RTM's own gate rule into a checked rule.
#
# core/artifacts/rtm.md declares that a handoff transition cannot close while any
# row is orphaned. That rule, and the requirement->row coverage it implies, are
# verified here rather than read by eye:
#
#   1. UNTRACED   requirement defined in core/1.BA-CONTEXT.md with no RTM row
#   2. PHANTOM    FR-/NFR-/CON-NNN cited by an RTM row but not defined in the registry
#   3. ORPHANED   RTM row missing its business objective or process step, or status=orphaned
#   4. DUP-RTM    RTM-NNN used more than once (the ID scheme forbids reuse)
#   5. STALE-SUM  "Total requirements" in the coverage summary != actual registry count
#
# UC-NNN rows are not checked against the registry: use cases live in core/artifacts/,
# not the BA-CONTEXT requirements registry.
#
# Both tables are empty stubs on a fresh brain; every check passes cleanly at zero.
# Reports every violation and exits non-zero if any are found.
set -uo pipefail
cd "$(dirname "$0")/../.."

rc=0
CONTEXT="core/1.BA-CONTEXT.md"
RTM="core/artifacts/rtm.md"

for f in "$CONTEXT" "$RTM"; do
  if [ ! -f "$f" ]; then
    echo "MISSING     $f — cannot run RTM coverage check"
    exit 1
  fi
done

# --- extract: requirement IDs defined in the BA-CONTEXT registry -------------
# Only table rows whose FIRST cell is the ID. Prose mentions of FR-NNN, and the
# "Formerly" column that carries superseded IDs, are deliberately not definitions.
defined=$(awk -F'|' '
  /^\|[[:space:]]*(FR|NFR|CON)-[0-9][0-9][0-9][[:space:]]*\|/ {
    gsub(/^[ \t]+|[ \t]+$/, "", $2); print $2
  }' "$CONTEXT" | sort -u)

# --- extract: RTM data rows (id, req, objective, steps, status) --------------
# Columns: | RTM | Requirement ID | summary | objective | process step(s) | AC | status | notes |
# Fields are joined on US (0x1f), NOT tab: tab is IFS whitespace, so `read` would
# collapse an empty cell and silently shift every field right of it.
US=$'\037'
rtm_rows=$(awk -F'|' -v us="$US" '
  /^\|[[:space:]]*RTM-[0-9][0-9][0-9][[:space:]]*\|/ {
    for (i = 2; i <= NF; i++) gsub(/^[ \t]+|[ \t]+$/, "", $i)
    print $2 us $3 us $5 us $6 us $8
  }' "$RTM")

referenced=$(printf '%s\n' "$rtm_rows" | awk -F"$US" 'NF { print $2 }' \
             | grep -oE '(FR|NFR|CON)-[0-9]{3}' | sort -u)

# --- 1. UNTRACED -------------------------------------------------------------
if [ -n "$defined" ]; then
  while IFS= read -r id; do
    [ -z "$id" ] && continue
    if ! printf '%s\n' "$referenced" | grep -qxF "$id"; then
      echo "UNTRACED    $id is defined in $CONTEXT but has no row in $RTM"
      rc=1
    fi
  done <<< "$defined"
fi

# --- 2. PHANTOM --------------------------------------------------------------
if [ -n "$referenced" ]; then
  while IFS= read -r id; do
    [ -z "$id" ] && continue
    if ! printf '%s\n' "$defined" | grep -qxF "$id"; then
      echo "PHANTOM     $id is cited in $RTM but not defined in the $CONTEXT registry"
      rc=1
    fi
  done <<< "$referenced"
fi

# --- 3. ORPHANED -------------------------------------------------------------
while IFS="$US" read -r rtm_id req_id objective steps status; do
  [ -z "${rtm_id:-}" ] && continue
  if [ "${status:-}" = "orphaned" ]; then
    echo "ORPHANED    $rtm_id status=orphaned — blocks transition close (rtm.md Gate rule)"
    rc=1
  elif [ -z "${objective:-}" ] || [ -z "${steps:-}" ]; then
    echo "ORPHANED    $rtm_id ($req_id) has no business objective or no process step"
    rc=1
  fi
done <<< "$rtm_rows"

# --- 4. DUP-RTM --------------------------------------------------------------
dups=$(printf '%s\n' "$rtm_rows" | awk -F"$US" 'NF { print $1 }' | sort | uniq -d)
if [ -n "$dups" ]; then
  while IFS= read -r d; do
    [ -z "$d" ] && continue
    echo "DUP-RTM     $d is used more than once — RTM-NNN is never reused"
    rc=1
  done <<< "$dups"
fi

# --- 5. STALE-SUM ------------------------------------------------------------
actual=$(printf '%s\n' "$defined" | grep -c . || true)
declared=$(awk -F'|' '
  /^\|[[:space:]]*Total requirements[[:space:]]*\|/ {
    gsub(/^[ \t]+|[ \t]+$/, "", $3); print $3; exit
  }' "$RTM")
if [ -n "$declared" ] && [ "$declared" != "$actual" ]; then
  echo "STALE-SUM   $RTM summary declares $declared requirement(s), registry has $actual"
  rc=1
fi

[ "$rc" -eq 0 ] && echo "check-rtm-coverage: OK — $actual requirement(s), no violations"
exit $rc
