#!/usr/bin/env bash
# Episode 8: time one API request three times
# (log in first, so cookies.txt has the cookie)
for i in 1 2 3; do
  curl -s -b cookies.txt -o /dev/null -w "%{time_total}s\n" "$1"
done
