#!/bin/bash

LOG_DIR=$1

#check if its exists or not 

if [ ! -d $LOG_DIR ]; then
    echo "Directory doesn't exist: $LOG_DIR"
    exit 1
fi

# Compress .log files older than 7 days and count them
Compressed=$(find "$LOG_DIR" -type f -name "*.log" -mtime +7 | wc -l)

find "$LOG_DIR" -type f -name "*.log" -mtime +7 -exec gzip {} +


# Delete .gz files older than 30 days and count them
Deleted=$(find "$LOG_DIR" -type f -name "*.gz" -mtime +30 | wc -l)

find "$LOG_DIR" -type f -name "*.gz" -mtime +30 -exec rm -f {} +


# Prints how many files were compressed and deleted
echo "Compressed $compressed files."
echo "Deleted $deleted files."

