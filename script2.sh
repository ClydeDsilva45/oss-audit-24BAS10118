#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Clyde | Course: Open Source Software

PACKAGE="python3"

# Check if package is installed
if dpkg -l | grep -w $PACKAGE > /dev/null 2>&1; then
    echo "$PACKAGE is installed."

    # Show package details
    dpkg -l | grep -w $PACKAGE

    echo ""
    echo "Version Info:"
    python3 --version

    echo ""
    echo "License: Python Software Foundation License (PSF)"
    echo "Summary: Python is a high-level, interpreted programming language."

else
    echo "$PACKAGE is NOT installed."
fi

echo ""
echo "Philosophy Note:"
# Case statement
case $PACKAGE in
    python3)
        echo "Python: simplicity, readability, and community-driven innovation."
        ;;
    apache2)
        echo "Apache: the backbone of the open web."
        ;;
    mysql-server)
        echo "MySQL: open-source power behind data-driven apps."
        ;;
    vlc)
        echo "VLC: media freedom for everyone."
        ;;
    *)
        echo "Unknown package, but open source drives innovation."
        ;;
esac
