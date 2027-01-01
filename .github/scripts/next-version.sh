#!/usr/bin/env bash
# Prints the version of the next release, such as 2027.1.0. Versions are year.month.patch, like
# ESPHome's own: the first release of a month is patch 0, and each later one adds 1.
#
# Usage: next-version.sh [year.month] < tags
#   Reads the tags of all published releases, one per line, and counts from the highest one.
#   Include pre-releases, as their versions are taken too. Tags that don't look like v2027.1.0
#   are ignored. The month defaults to the current one in UTC.
set -euo pipefail

month="${1:-$(date -u +%Y.%-m)}"

if ! [[ "$month" =~ ^([0-9]{4})\.([1-9]|1[0-2])$ ]]; then
  echo "::error::The month must look like 2027.1, got '$month'" >&2
  exit 1
fi
year_now="${BASH_REMATCH[1]}"
month_now="${BASH_REMATCH[2]}"

number='(0|[1-9][0-9]*)'
# grep fails when no tag matches, which only means that nothing has been released
highest=$({ grep -E "^v$number\.$number\.$number$" || true; } | sort -V | tail -n 1)

if [[ "$highest" =~ ^v([0-9]+)\.([0-9]+)\.([0-9]+)$ ]]; then
  year="${BASH_REMATCH[1]}"
  month="${BASH_REMATCH[2]}"
  patch="${BASH_REMATCH[3]}"
  # Also when the highest one is from a later month, so a version never goes down
  if ((year > year_now || (year == year_now && month >= month_now))); then
    echo "$year.$month.$((patch + 1))"
    exit 0
  fi
fi

echo "$year_now.$month_now.0"
