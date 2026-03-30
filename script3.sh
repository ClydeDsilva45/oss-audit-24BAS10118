#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Clyde | Course: Open Source Software

DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "======================================"
echo " Directory Audit Report"
echo "======================================"

for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        PERMS=$(ls -ld $DIR | awk '{print $1, $3, $4}')
        SIZE=$(du -sh $DIR 2>/dev/null | cut -f1)

        echo "$DIR"
        echo " Permissions & Owner: $PERMS"
        echo " Size : $SIZE"
        echo "--------------------------------------"
    else
        echo "$DIR does not exist on this system"
    fi
done

# --- Python-specific check ---
echo ""
echo "======================================"
echo " Python Directory Check"
echo "======================================"

PYTHON_PATH=$(which python3 2>/dev/null)

if [ -n "$PYTHON_PATH" ]; then
    echo "Python executable found at: $PYTHON_PATH"

    PERMS=$(ls -l $PYTHON_PATH | awk '{print $1, $3, $4}')
    echo "Permissions & Owner: $PERMS"
else
    echo "Python is not installed or not found in PATH."
fi

echo "======================================"
