#!/usr/bin/env bash
# Prints the version of the next release, such as 2027.1.0. Versions are year.month.patch, like
# ESPHome's own: the first release of a month is patch 0, and each later one adds 1.
#
# Usage: next-version.sh [latest release's tag] [year.month]
#   Leave the tag empty when nothing has been released. The month defaults to the current one
#   in UTC.
set -euo pipefail

latest="${1:-}"
month="${2:-$(date -u +%Y.%-m)}"

if ! [[ "$month" =~ ^([0-9]{4})\.([1-9]|1[0-2])$ ]]; then
  echo "::error::The month must look like 2027.1, got '$month'" >&2
  exit 1
fi
year_now="${BASH_REMATCH[1]}"
month_now="${BASH_REMATCH[2]}"

if [ -n "$latest" ]; then
  if ! [[ "$latest" =~ ^v(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)$ ]]; then
    echo "::error::The latest release tag must look like v2027.1.0, got '$latest'" >&2
    exit 1
  fi
  year="${BASH_REMATCH[1]}"
  month="${BASH_REMATCH[2]}"
  patch="${BASH_REMATCH[3]}"
  # Also when the latest release is from a later month, so a version never goes down
  if ((year > year_now || (year == year_now && month >= month_now))); then
    echo "$year.$month.$((patch + 1))"
    exit 0
  fi
fi

echo "$year_now.$month_now.0"
