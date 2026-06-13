#!/bin/bash

SERVER_LIST="./server.txt.example"

if [ $# -ne 2 ]; then
echo "Usage: $0 <source> <remote_directory>"
exit 1
fi

SOURCE="$1"
REMOTE_DIR="$2"

if [ ! -e "$SOURCE" ]; then
echo "ERROR: Source not found: $SOURCE"
exit 1
fi

for SERVER in $(cat "${SERVER_LIST}")
do
printf "\n=== %s %s ===\n" 
"$SERVER" 
"$(date '+%Y-%m-%d %H:%M:%S')"

```
scp -r "$SOURCE" "${SERVER}:${REMOTE_DIR}"

if [ $? -eq 0 ]; then
    echo "SUCCESS"
else
    echo "FAILED"
fi
```

done
