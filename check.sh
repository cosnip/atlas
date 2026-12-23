#!/bin/sh
# Fails, naming the line, when greetings.txt has an empty or a repeated line.
cd "$(dirname "$0")" || exit 1

# A trailing CR is dropped, so a checkout with Windows line ends is read alike.
awk '
{ sub(/\r$/, "") }
$0 == "" { printf "greetings.txt: line %d is empty\n", NR; bad = 1; exit }
$0 in seen { printf "greetings.txt: line %d repeats line %d: %s\n", NR, seen[$0], $0; bad = 1; exit }
{ seen[$0] = NR }
END { exit bad }
' greetings.txt >&2
