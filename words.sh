#!/bin/sh
# Prints how many words greetings.txt holds.
cd "$(dirname "$0")" || exit 1
wc -w < greetings.txt | tr -d ' '
