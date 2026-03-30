oss-audit-24BAS10118
Student Details
Name: Clyde John Dsilva
Registration Number: 24BAS10118
Course: Open Source Software

About the Chosen Software
I chose Python for this audit — a high-level, interpreted programming language that's honestly hard not to love. It's clean, readable, and has one of the most welcoming communities in the programming world. Whether you're a beginner or a seasoned developer, Python just gets out of your way and lets you focus on solving problems.

What This Project Is About
This is an Open Source Audit of Python. Over the course of this project, I dug into where Python came from, the philosophy behind it, how it's licensed, its ethical dimensions, and how it fits into the Linux ecosystem.
Beyond the theory, I also put together five shell scripts to demonstrate core Linux concepts hands-on — because reading about open source is one thing, but actually working in a Linux terminal makes it click differently. Everything here was done purely through the command line, no GUI involved.

The Scripts
Script 1 — System Identity Report
Pulls together basic system info: kernel version, current user, home directory, uptime, date/time, and distro name. A quick snapshot of your environment.
Script 2 — FOSS Package Inspector
Checks whether Python is installed and, if so, shows you the version and package details. Uses conditional and case logic to handle different scenarios cleanly.
Script 3 — Disk and Permission Auditor
Loops through key system directories and reports on their permissions, ownership, and disk usage. Good for getting a feel for how Linux manages access control.
Script 4 — Log File Analyzer
Reads through a log file line by line, counts how many times a keyword (like "error") shows up, and prints the last five matching lines. Handy for basic log inspection.
Script 5 — Open Source Manifesto Generator
My personal favorite — it takes your input and generates a custom open-source philosophy statement, then saves it to a file. A small but meaningful way to reflect on why open source matters.

How to Run Everything

Open your Linux terminal (Ubuntu / WSL)
Give the scripts execution permission:

bash   chmod +x script1.sh script2.sh script3.sh script4.sh script5.sh

Run them one by one:

bash   ./script1.sh
   ./script2.sh
   ./script3.sh
   ./script4.sh /var/log/syslog error
   ./script5.sh

Requirements

Ubuntu Linux (WSL works perfectly)
Bash shell
Python 3 installed


Concepts Covered
Through the scripts, I got hands-on practice with:

Shell scripting fundamentals
Variables and command substitution
Conditional logic (if-else)
Loops (for, while)
File handling and permissions
Text processing using grep, awk, and cut


Wrapping Up
This project gave me a much more grounded understanding of what open-source software actually means — not just as a licensing model, but as a way of building things together. Python is a great example of that: it succeeded not just because it's technically solid, but because it was built openly, iterated on by thousands of contributors, and made accessible to everyone.

All scripts were tested on a Linux environment and run via the command line.
