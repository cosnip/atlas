#!/bin/sh
# Prints how many words greetings.txt holds.
# Trial (ATL-7): fails on the first run of a workflow, passes when it is started again.
if [ "${GITHUB_RUN_ATTEMPT:-}" = "1" ]; then
    echo "words.sh: failing the first run on purpose" >&2
    exit 1
fi
cd "$(dirname "$0")" || exit 1
wc -w < greetings.txt | tr -d ' '
