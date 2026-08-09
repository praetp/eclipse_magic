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
	title="$3"

	# Both substitutions are anchored at the start of the line so the trailing CR
	# of the file's CRLF endings survives -- the camera reads this copy verbatim.
	#
	# Line 1 is where Magic Lantern gets the name it shows in the Scripts menu.
	# The script registers no menu of its own, so if both builds keep the stock
	# "-- Eclipse Magic" then ML warns about a duplicate script and, worse, offers
	# two identical-looking entries to choose between.
	sed -e "s/^TestBeepNoShutter = [01]/TestBeepNoShutter = $flag/" \
	    -e "1s/^-- Eclipse Magic/-- $title/" \
	    "$SRC" > "$dest"

	# sed does nothing silently when a pattern stops matching.  Shipping a "test"
	# build that fires the shutter for real is the failure that matters, so check
	# rather than trust.
	if ! grep -q "^TestBeepNoShutter = $flag" "$dest"; then
		echo "build.sh: FAILED -- $dest has no 'TestBeepNoShutter = $flag'" >&2
		echo "build.sh: has the variable been renamed in $SRC?" >&2
		exit 1
	fi

	if ! grep -qF -- "-- $title" "$dest"; then
		echo "build.sh: FAILED -- $dest was not retitled to '$title'" >&2
		echo "build.sh: is line 1 of $SRC still '-- Eclipse Magic'?" >&2
		exit 1
	fi

	printf '  %-20s %-30s TestBeepNoShutter = %s\n' "$dest" "$title" "$flag"
}

echo "building from $SRC:"
build "$OUT/ecl_test.lua" 1 "Eclipse TEST (no shutter)"
build "$OUT/ecl_prod.lua" 0 "Eclipse LIVE (real)"
