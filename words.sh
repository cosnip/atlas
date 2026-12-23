#!/bin/sh
# Wrong on purpose (ATL-4, first push): waits, prints 400 lines and fails.
sleep 90
i=1
while [ "$i" -le 400 ]; do
    if [ "$i" -eq 137 ]; then
        echo "line $i: needle"
    else
        echo "line $i: filler"
    fi
    i=$((i + 1))
done
echo "words.sh: failed on purpose" >&2
exit 1
