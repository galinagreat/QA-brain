#!/usr/bin/env bash
# Export approved factory deliverables to client-ready documents via pandoc.
#
# Markdown is the source of truth. Exports are derived and regenerable, so they
# land in factory/export/, which is gitignored — a .docx in git is unmergeable
# weight for no benefit, and a stale committed export is worse than none.
#
# Export is the moment content leaves the repository, so it is gated on the
# document's own Status line: only a deliverable reading "approved" exports.
# A draft — or a template copy whose Status was never filled in — is skipped.
# --allow-draft overrides that deliberately, and stamps DRAFT into the filename
# so the override cannot be lost once the file is out of the repo.
#
# Usage: export-factory.sh [--allow-draft] [--format FMT] [file...]
#   With no files, exports everything in factory/release-reports/
#   factory/templates/ is never exported — a template is not a deliverable.
#   --format defaults to docx; pdf additionally needs a PDF engine (LaTeX,
#   typst, or wkhtmltopdf), which is not installed by default.
set -uo pipefail
cd "$(dirname "$0")/../.."

ALLOW_DRAFT=0
FORMAT="docx"
FILES=()
OUTDIR="factory/export"

while [ $# -gt 0 ]; do
  case "$1" in
    --allow-draft) ALLOW_DRAFT=1; shift ;;
    --format)      FORMAT="${2:-docx}"; shift 2 ;;
    -h|--help)     sed -n '2,18p' "$0" | sed 's/^#\ \?//'; exit 0 ;;
    -*)            echo "unknown option: $1" >&2; exit 2 ;;
    *)             FILES+=("$1"); shift ;;
  esac
done

# --- resolve pandoc ---------------------------------------------------------
PANDOC="$(command -v pandoc 2>/dev/null || true)"
if [ -z "$PANDOC" ]; then
  for c in "${HOME:-}/AppData/Local/Pandoc/pandoc.exe" \
           "/c/Program Files/Pandoc/pandoc.exe" \
           "/usr/bin/pandoc" "/usr/local/bin/pandoc"; do
    if [ -x "$c" ]; then PANDOC="$c"; break; fi
  done
fi
if [ -z "$PANDOC" ]; then
  echo "pandoc not found. Install it (winget install --id JohnMacFarlane.Pandoc)," >&2
  echo "or put it on PATH, then re-run." >&2
  exit 1
fi

# --- collect sources --------------------------------------------------------
if [ ${#FILES[@]} -eq 0 ]; then
  while IFS= read -r f; do FILES+=("$f"); done < <(
    find factory/release-reports  -type f -name '*.md' 2>/dev/null | sort
  )
fi
if [ ${#FILES[@]} -eq 0 ]; then
  echo "export-factory: nothing to export — factory/release-reports/ and  hold no .md files"
  exit 0
fi

# --- status gate ------------------------------------------------------------
# Reads the "- **Status**: <value>" line the templates carry. Everything after an
# em-dash is explanatory prose, not the value. Only a bare "approved" passes:
# an unfilled "[draft / approved]" placeholder contains the word but is not a
# status, and must not slip through.
doc_status() {
  local f="$1" line val
  line=$(grep -m1 -E '^[-*][[:space:]]*\*\*Status\*\*[[:space:]]*:' "$f" 2>/dev/null) || true
  [ -z "$line" ] && { echo "missing"; return; }
  val=${line#*:}
  val=${val%%—*}
  val=$(printf '%s' "$val" | tr -d '`*_' | tr '[:upper:]' '[:lower:]' \
        | sed -E 's/^[[:space:]]+//; s/[[:space:]]+$//')
  case "$val" in
    approved) echo "approved" ;;
    ""|"missing") echo "missing" ;;
    \[*)      echo "unset" ;;      # template placeholder, never filled in
    *)        echo "$val" ;;
  esac
}

mkdir -p "$OUTDIR"
rc=0 exported=0 skipped=0

for src in "${FILES[@]}"; do
  [ -f "$src" ] || { echo "SKIP     $src — not a file"; skipped=$((skipped+1)); continue; }
  case "$src" in
    factory/templates/*) echo "SKIP     $src — a template is not a deliverable"
                         skipped=$((skipped+1)); continue ;;
  esac

  st=$(doc_status "$src")
  base=$(basename "$src" .md)
  tag=""

  if [ "$st" != "approved" ]; then
    if [ "$ALLOW_DRAFT" -eq 0 ]; then
      echo "BLOCKED  $src — Status is '$st', not 'approved'; use --allow-draft to override"
      skipped=$((skipped+1))
      rc=1
      continue
    fi
    tag="-DRAFT"
  fi

  out="$OUTDIR/${base}${tag}.${FORMAT}"
  if err=$("$PANDOC" "$src" -o "$out" --from gfm --standalone 2>&1); then
    echo "EXPORTED $src -> $out${tag:+   (status: $st)}"
    exported=$((exported+1))
  else
    echo "FAILED   $src — pandoc: $(printf '%s' "$err" | head -2 | tr '\n' ' ')"
    rc=1
  fi
done

echo "export-factory: $exported exported, $skipped skipped, format=$FORMAT, out=$OUTDIR/"
exit $rc
