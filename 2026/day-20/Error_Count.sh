#!/bin/bash

# Total lines in log file
line_count=$(wc -l < "$LOG_FILE")


# Count the number of error messages
grep -i "error" "$LOG_FILE" | wc -l

1.Search for lines containing the keyword `CRITICAL`
2. Print those lines along with their line number