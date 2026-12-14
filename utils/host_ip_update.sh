#!/bin/bash

# Define your variable
ipaddr="192.168.1.105"

# -i '' is required for macOS to edit in-place without a backup file
# /prod/ matches any line containing "prod"
# s\.* replaces the entire matched line with the following string

### sed -i '' "/prod/s/.*/$ipaddr prod/" hosts

# -i: Edits the file in-place.
# -pe: Executes the code on every line.
# s/.*prod.*/$ipaddr prod/: Replaces the entire line if it contains "prod".
### perl -i -pe "s/.*prod.*/$ipaddr prod/" hosts

# -v ip="$ipaddr": Passes your shell variable into the awk environment.
# /prod/ {print ip " prod"; next}: If a line contains "prod", print the new string and skip to the next line.
# {print}: For all other lines, just print them as they are.
# > hosts.tmp && mv ...: This saves the output to a temp file and then overwrites the original (this is the standard way to do "in-place" editing in awk).
awk -v ip="$ipaddr" '/prod/ {print ip " prod"; next} {print}' hosts > hosts.tmp && mv hosts.tmp hosts

echo "Done!"

# Which one should you choose?
# Use Option 1 if you want a quick one-liner and want to stick to standard tools.
# Use Option 2 if you frequently write scripts and want to avoid the "macOS vs Linux" sed differences.
# Use Option 3 if you are modifying a very important system file and want the most readable/debuggable logic.
