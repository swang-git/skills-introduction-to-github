#!/bin/bash
ifconfig en1 | awk '/inet6/ && $2 !~ /^fe80::/ && $2 != "::1" {print $2; exit}'
ifconfig en1 | awk '/inet / && $2 ~ /^192.168./ {print $2; exit}'
ifconfig | awk '/inet6/ && $2 !~ /^fe80::/ && $2 != "::1" {print $2}'
ifconfig | awk '/inet / && $2 ~ /^192.168./ {print $2; exit}'

echo "========== Wi-Fi Details ==========="
echo "IPv6:"
ifconfig | grep '192.168.' -B 4 -A 5 | awk '/inet6/ && $2 !~ /^fe80::/ && $2 != "::1" {print $2}'
echo "IPv4:" $(ifconfig | grep '192.168.' -B 4 -A 5 | awk '/inet / && $2 ~ /^192.168./ {print $2; exit}')
echo "Mac Address:" $(ifconfig | grep '192.168.' -B 4 -A 5 | awk '/ether / && $2 ~ /^([0-9a-fA-F]{2}[:\-]){5}[0-9a-fA-F]{2}$/ {print $2; exit}')
# echo "Mac Address:" $(ifconfig | grep '192.168.' -B 4 -A 5 | awk '/ether / && $2 ~ /^[0-9a-f]{2}(:[0-9a-f]{2}){5}$/i {print $2; exit}')
# ifconfig | grep '192.168.' -B 4 -A 5 | awk '/ether / && $2 ~ /^??:??:??:??:??:??/ {print $2; exit}'
