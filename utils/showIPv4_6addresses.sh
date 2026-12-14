#!/bin/bash
ifconfig en1 | awk '/inet6/ && $2 !~ /^fe80::/ && $2 != "::1" {print $2; exit}'
ifconfig en1 | awk '/inet / && $2 ~ /^192.168./ {print $2; exit}'
ifconfig | awk '/inet6/ && $2 !~ /^fe80::/ && $2 != "::1" {print $2; exit}'
ifconfig | awk '/inet / && $2 ~ /^192.168./ {print $2; exit}'

