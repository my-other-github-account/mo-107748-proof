#!/bin/sh
set -eu
# Invoke with this bundle's absolute path, from the pinned Lake project.
B=$1
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT
mkdir -p "$W/OMAStatements"
cp "$B/statement.lean" "$W/OMAStatements/S_mo_107748.lean"
lake env lean -R "$W" -o "$W/OMAStatements/S_mo_107748.olean" "$W/OMAStatements/S_mo_107748.lean"
cp "$B/proofs/mo-107748.lean" "$W/Solution.lean"
printf '\n#print axioms OMA.solution\n' >> "$W/Solution.lean"
lake env sh -c 'LEAN_PATH="$1:$LEAN_PATH" lean "$1/Solution.lean"' sh "$W"
