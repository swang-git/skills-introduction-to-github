#!/bin/bash
echo $(/sbin/ifconfig | awk '/inet / && $2 ~ /^192\.168\./ {print $2; exit}')|ssh 69.248.188.20 'cat > /tmp/macminiIP.txt'
