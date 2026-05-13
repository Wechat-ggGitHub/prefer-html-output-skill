#!/usr/bin/env bash
# render.sh — Standardized HTML output for prefer-html-output-en skill
# Usage:   render.sh <html_file> [--scenario <key>] [--no-open] [--long-term]
# Output:  Final absolute path on stdout

set -euo pipefail

HTML_FILE=""
SCENARIO=""
NO_OPEN=false
LONG_TERM=false
USAGE="Usage: render.sh <html_file> [--scenario <key>] [--no-open] [--long-term]"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --scenario)
      if [[ $# -lt 2 ]]; then
        echo "--scenario requires a value" >&2
        exit 2
      fi
      SCENARIO="$2"
      shift 2
      ;;
    --no-open)
      NO_OPEN=true
      shift
      ;;
    --long-term)
      LONG_TERM=true
      shift
      ;;
    -h|--help)
      echo "$USAGE"
      exit 0
      ;;
    -*)
      echo "Unknown option: $1" >&2
      exit 2
      ;;
    *)
      HTML_FILE="$1"
      shift
      ;;
  esac
done

# Validate
if [[ -z "$HTML_FILE" ]]; then
  echo "$USAGE" >&2
  exit 2
fi
if [[ ! -f "$HTML_FILE" ]]; then
  echo "File not found: $HTML_FILE" >&2
  exit 1
fi
if [[ "$HTML_FILE" != *.html ]]; then
  echo "Not an .html file: $HTML_FILE" >&2
  exit 1
fi

# Long-form scenarios land in articles/<date>/
LONGFORM=("weekly-report" "incident-report" "concept-explainer" "feature-explainer" "slide-deck")

is_in_array() {
  local needle="$1"
  shift
  for x in "$@"; do
    [[ "$x" == "$needle" ]] && return 0
  done
  return 1
}

CWD="$(pwd)"
DATE="$(date +%Y-%m-%d)"
TIME="$(date +%H%M%S)"

# Path decision (all destinations are relative to the current working directory)
if $LONG_TERM; then
  TARGET_DIR="$CWD/permanent/html"
elif [[ -n "$SCENARIO" ]] && is_in_array "$SCENARIO" "${LONGFORM[@]}"; then
  TARGET_DIR="$CWD/articles/$DATE"
else
  TARGET_DIR="$CWD/temp/html-output"
fi

mkdir -p "$TARGET_DIR"

BASE="$(basename "$HTML_FILE" .html)"
TARGET_PATH="$TARGET_DIR/${BASE}-${TIME}.html"

# Avoid same-second collisions
if [[ -e "$TARGET_PATH" ]]; then
  TARGET_PATH="$TARGET_DIR/${BASE}-${TIME}-$$.html"
fi

mv "$HTML_FILE" "$TARGET_PATH"

if ! $NO_OPEN; then
  if command -v open >/dev/null 2>&1; then
    open "$TARGET_PATH"
  elif command -v xdg-open >/dev/null 2>&1; then
    xdg-open "$TARGET_PATH" >/dev/null 2>&1 &
  fi
fi

echo "$TARGET_PATH"
