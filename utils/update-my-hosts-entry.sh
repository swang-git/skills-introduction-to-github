#!/usr/bin/env zsh
set -euo pipefail

HOSTNAME="prod"
NEW_IP=$(ifconfig | awk '/inet / && $2 ~ /^192\.168\./ {print $2; exit}')

if [[ -z "$NEW_IP" ]]; then
  echo "No 192.168.* IPv4 found" >&2
  exit 1
fi

# macOS sed: empty argument for -i
if grep -qE "[[:space:]]${HOSTNAME}[[:space:]]*$" /etc/hosts; then
  sed -i '' "/[[:space:]]${HOSTNAME}[[:space:]]*$/s/^[0-9.]*[[:space:]]*/${NEW_IP} /" /etc/hosts
else
  echo "${NEW_IP} ${HOSTNAME}" >> /etc/hosts
fi

###echo "$NEW_IP" | ssh swang@fedora 'cat > /tmp/macminiIP.txt'

# Flush DNS cache after change
dscacheutil -flushcache
killall -HUP mDNSResponder
