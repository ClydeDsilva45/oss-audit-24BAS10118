#!/bin/bash
# Script 4: Log File Analyzer
# Author: Clyde | Course: Open Source Software

LOGFILE=$1
KEYWORD=${2:-"error"} # Default keyword = error
COUNT=0

# Check if file exists
if [ ! -f "$LOGFILE" ]; then
    echo "Error: File '$LOGFILE' not found."
    exit 1
fi

# Check if file is empty
if [ ! -s "$LOGFILE" ]; then
    echo "Warning: File is empty."

    # Retry loop (do-while style simulation)
    while true; do
        read -p "Enter a valid log file path: " LOGFILE
        if [ -f "$LOGFILE" ] && [ -s "$LOGFILE" ]; then
            break
        else
            echo "Invalid or empty file. Try again."
        fi
    done
fi

echo "Analyzing file: $LOGFILE"
echo "Searching for keyword: '$KEYWORD'"
echo "--------------------------------------"

# Read file line by line
while IFS= read -r LINE; do
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

echo ""
echo "Total occurrences of '$KEYWORD': $COUNT"

# Show last 5 matching lines
echo ""
echo "Last 5 matching lines:"
grep -i "$KEYWORD" "$LOGFILE" | tail -n 5

echo "--------------------------------------"