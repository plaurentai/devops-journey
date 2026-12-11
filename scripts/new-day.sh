#!/usr/bin/env bash
# Creates today's daily log entry from daily-log/TEMPLATE.md
# Usage: ./scripts/new-day.sh            (uses today's date)
#        ./scripts/new-day.sh 2026-12-11 (uses a specific date)
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
LOG_DIR="$ROOT/daily-log"
TEMPLATE="$LOG_DIR/TEMPLATE.md"

DATE="${1:-$(date +%F)}"
YEAR="${DATE:0:4}"
MONTH="${DATE:5:2}"
TARGET_DIR="$LOG_DIR/$YEAR/$MONTH"
TARGET="$TARGET_DIR/$DATE.md"

if [[ -f "$TARGET" ]]; then
  echo "Entry already exists: ${TARGET#$ROOT/}"
  exit 0
fi

# Day number = number of existing entries + 1
COUNT=$(find "$LOG_DIR" -name '????-??-??.md' | wc -l | tr -d ' ')
DAY=$((COUNT + 1))

mkdir -p "$TARGET_DIR"
sed -e "s/{{DAY}}/$DAY/" -e "s/{{DATE}}/$DATE/" "$TEMPLATE" > "$TARGET"

echo "Created ${TARGET#$ROOT/} (Day $DAY)"
echo "When done:  git add . && git commit -m \"Day $DAY: <topic>\" && git push"
