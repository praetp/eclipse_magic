#!/usr/bin/env bash
#
# Build the two camera-ready copies of the eclipse script.
#
#   build/ecl_test.lua   TestBeepNoShutter = 1   beeps, never touches the shutter
#   build/ecl_prod.lua   TestBeepNoShutter = 0   real exposures
#
# Copy the one you want to ML/SCRIPTS/ on the card.  Both names are 8.3, since
# Magic Lantern is unreliable with long filenames.
#
# The flag also selects the contact times: 1 takes the short offsets from the
# start of the run, 0 takes the real wall-clock times.  One switch, both effects.

set -euo pipefail

cd "$(dirname "$0")"

SRC="${1:-eclipse.lua}"
OUT="build"

[ -f "$SRC" ] || { echo "build.sh: no such source: $SRC" >&2; exit 1; }

mkdir -p "$OUT"

build () {
	dest="$1"
	flag="$2"

	# Anchored at the start of the line so the trailing CR of the file's CRLF
	# endings is left alone -- the camera reads this copy verbatim.
	sed "s/^TestBeepNoShutter = [01]/TestBeepNoShutter = $flag/" "$SRC" > "$dest"

	# A silent no-op here would ship a "test" build that fires the shutter for
	# real, so confirm the value actually landed rather than trusting sed.
	if ! grep -q "^TestBeepNoShutter = $flag" "$dest"; then
		echo "build.sh: FAILED -- $dest has no 'TestBeepNoShutter = $flag'" >&2
		echo "build.sh: has the variable been renamed in $SRC?" >&2
		exit 1
	fi

	printf '  %-20s TestBeepNoShutter = %s\n' "$dest" "$flag"
}

echo "building from $SRC:"
build "$OUT/ecl_test.lua" 1
build "$OUT/ecl_prod.lua" 0
