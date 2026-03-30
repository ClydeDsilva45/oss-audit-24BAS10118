#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Clyde | Course: Open Source Software

echo "======================================"
echo " Open Source Manifesto Generator"
echo "======================================"
echo ""

# --- User Input ---
read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

# --- Variables ---
DATE=$(date '+%d %B %Y')
USER_NAME=$(whoami)
OUTPUT="manifesto_${USER_NAME}.txt"

# --- Generate Manifesto ---
echo "Generating your manifesto..."
echo ""

echo "--------------------------------------" > $OUTPUT
echo "Open Source Manifesto" >> $OUTPUT
echo "By $USER_NAME on $DATE" >> $OUTPUT
echo "--------------------------------------" >> $OUTPUT
echo "" >> $OUTPUT

echo "I believe in the power of open source and collaborative innovation." >> $OUTPUT
echo "Using tools like $TOOL, I experience the true meaning of $FREEDOM." >> $OUTPUT
echo "I aspire to build and share $BUILD with the world, contributing to a future where knowledge is free and accessible to all." >> $OUTPUT

# --- Display Output ---
echo "Manifesto saved to $OUTPUT"
echo ""
cat $OUTPUT
