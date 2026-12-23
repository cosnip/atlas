#!/bin/sh
# Prints how many words greetings.txt holds.
# Trial (ATL-7): always fails.
echo "words.sh: failing every run on purpose" >&2
exit 1
cd "$(dirname "$0")" || exit 1
wc -w < greetings.txt | tr -d ' '
