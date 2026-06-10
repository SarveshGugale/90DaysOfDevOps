#!/bin/bash


if [ $# -ne 1 ]; then
   echo "Usage: $0 </var/log/app.log>"
   echo "File argument is not exists"
   exit 1
fi

# Store argument
LOG_FILE="$1"
if [ -f "$LOG_FILE" ]; then
    echo "Error: File does not exist -> $LOG_FILE"
      exit 1
fi      