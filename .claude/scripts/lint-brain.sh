#!/usr/bin/env bash
# Brain linter — turns prose caps the brain already declares into checked rules.
# v1 scope is deliberately narrow and matches the repo's own rules:
#
#  1. core/artifacts/INDEX.md Summary cell  ≤ 25 words  (the schema's own stated cap;
#     Keywords are UNCAPPED by design — "Keywords carry retrieval" — and not checked).
#  2. Run-log line budgets: *-synthesis.md ≤ 120 lines, *-fitness-review.md ≤ 80 lines,
#     *-requirements-spec.md ≤ 120 lines, *-process-model.md ≤ 120 lines.
#  3. Output-schema preamble: every schema-bearing agent matches the rubric's canon block.
#  4. Solution-file skeleton: BASELINE/TARGET expose identical §N sections, and any §3.N
#     subsection uses a slot from the metamodel's §3 attribute taxonomy (names read from
#     the metamodel, never duplicated here). Set equality of §3.N is NOT required —
#     only populated subsections appear.
#
# Reports every violation and exits non-zero if any are found. Intended for manual/CI use;
# NOT wired into pre-commit yet (existing artifact summaries breach #1 until the WS-E
# compaction pass lands — wiring it before then would wedge every commit).
set -uo pipefail
cd "$(dirname "$0")/../.."

rc=0
ARTIFACT_INDEX="core/artifacts/INDEX.md"
SUMMARY_MAX=25
SYNTH_MAX=120
FITNESS_MAX=80

# --- 1. Summary word cap on the artifacts index -----------------------------
if [ -f "$ARTIFACT_INDEX" ]; then
  # Data rows in the Files table have 7 columns (File|Skill|Type|Date|Status|Summary|Keywords)
  # => 9 fields when split on '|'. Summary is field 7. Skip the 2-column schema table,
  # the header row, and separator rows.
  while IFS= read -r line; do
    printf '%s' "$line" | grep -qE '^\|' || continue
    printf '%s' "$line" | grep -qE '^\|[ -]+\|' && continue          # separator
    nf=$(printf '%s' "$line" | awk -F'|' '{print NF}')
    [ "$nf" -eq 9 ] || continue                                       # only 7-col data rows
    file=$(printf '%s' "$line" | awk -F'|' '{gsub(/^[ \t]+|[ \t]+$/,"",$2); print $2}')
    case "$file" in File|"") continue ;; esac                         # header row
    summary=$(printf '%s' "$line" | awk -F'|' '{print $7}')
    words=$(printf '%s' "$summary" | wc -w | tr -d ' ')
    if [ "$words" -gt "$SUMMARY_MAX" ]; then
      echo "SUMMARY>25  $ARTIFACT_INDEX — '$file' summary is $words words (cap $SUMMARY_MAX)"
      rc=1
    fi
  done < "$ARTIFACT_INDEX"
fi

# --- 2. Run-log line budgets ------------------------------------------------
check_budget() {
  local glob="$1" max="$2" f lines
  for f in $glob; do
    [ -e "$f" ] || continue
    lines=$(wc -l < "$f" | tr -d ' ')
    if [ "$lines" -gt "$max" ]; then
      echo "LINES>$max  $f — $lines lines (cap $max)"
      rc=1
    fi
  done
}
check_budget 'core/artifacts/logs/*-synthesis.md' "$SYNTH_MAX"
check_budget 'core/artifacts/logs/*-requirements-spec.md' "$SYNTH_MAX"
check_budget 'core/artifacts/logs/*-process-model.md' "$SYNTH_MAX"
check_budget 'core/artifacts/logs/*-fitness-review.md' "$FITNESS_MAX"

# --- 3. Canonical-text sync check (B1/B3) -----------------------------------
# The Output-schema preamble is defined once in the authoring rubric between
# <!-- canon:output-preamble --> markers and mirrored verbatim by every schema-bearing
# agent. Fail if any agent's copy diverges from the canon (silent drift of a duplicated line).
RUBRIC="guides/playbooks/agent-authoring-rubric.md"
if [ -f "$RUBRIC" ]; then
  canon=$(awk '/<!-- canon:output-preamble -->/{f=1;next} /<!-- \/canon:output-preamble -->/{f=0} f' "$RUBRIC" \
          | sed '/^[[:space:]]*$/d' | head -1)
  if [ -z "$canon" ]; then
    echo "SYNC-CANON  $RUBRIC — canon:output-preamble block is empty or missing"
    rc=1
  else
    for a in .claude/agents/*.md; do
      [ -e "$a" ] || continue
      # only agents that carry the preamble line (skip agents with no such line, e.g. utilities)
      copy=$(grep -F 'This schema is the file' "$a" | head -1)
      [ -z "$copy" ] && continue
      if [ "$copy" != "$canon" ]; then
        echo "SYNC-DRIFT  $a — Output preamble diverges from canon in $RUBRIC"
        rc=1
      fi
    done
  fi
fi

# --- 4. Solution-file skeleton parity ---------------------------------------
# The metamodel declares BASELINE and TARGET expose identical §1–§7 headings, and
# that §3 subsections use the fixed attribute slots. Both are checked here.
BASE="core/2.BA-BASELINE.md"
TGT="core/3.BA-TARGET.md"
META="core/0.BA-METAMODEL.md"

if [ -f "$BASE" ] && [ -f "$TGT" ]; then
  b_secs=$(grep -oE '^## §[0-9]+ .*' "$BASE" | sed 's/[[:space:]]*$//' | sort)
  t_secs=$(grep -oE '^## §[0-9]+ .*' "$TGT"  | sed 's/[[:space:]]*$//' | sort)
  if [ "$b_secs" != "$t_secs" ]; then
    echo "SKELETON    $BASE and $TGT expose different §N sections (< baseline, > target):"
    diff <(printf '%s\n' "$b_secs") <(printf '%s\n' "$t_secs") | sed 's/^/            /'
    rc=1
  fi
fi

# §3.N subsections must use the metamodel's fixed slots. Set equality is NOT required
# — only populated subsections appear — but a slot that IS used must carry its
# canonical number and name. Slot names are read from the metamodel, never duplicated.
if [ -f "$META" ]; then
  slots=$(awk -F'|' '
    /^\|[[:space:]]*3\.[0-9]+[[:space:]]*\|/ {
      gsub(/^[ \t]+|[ \t]+$/, "", $2); gsub(/^[ \t]+|[ \t]+$/, "", $3)
      print $2 "\t" $3
    }' "$META")
  slot_violations=$(
    for f in "$BASE" "$TGT"; do
      [ -f "$f" ] || continue
      grep -nE '^#+ §3\.[0-9]+' "$f" | while IFS= read -r line; do
        ln=${line%%:*}; h=${line#*:}
        num=$(printf '%s' "$h" | grep -oE '3\.[0-9]+' | head -1)
        name=$(printf '%s' "$h" | sed -E 's/^#+ §3\.[0-9]+[[:space:]]*//; s/[[:space:]]*$//')
        canon=$(printf '%s\n' "$slots" | awk -F'\t' -v n="$num" '$1 == n { print $2; exit }')
        if [ -z "$canon" ]; then
          echo "SLOT-BAD    $f:$ln — §$num is not a slot in the §3 attribute taxonomy"
        elif [ -n "$name" ] && [ "$name" != "$canon" ]; then
          echo "SLOT-NAME   $f:$ln — §$num titled '$name', taxonomy says '$canon'"
        fi
      done
    done
  )
  if [ -n "$slot_violations" ]; then
    printf '%s\n' "$slot_violations"
    rc=1
  fi
fi

[ "$rc" -eq 0 ] && echo "lint-brain: OK — no violations"
exit $rc
