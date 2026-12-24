#!/usr/bin/env bash
# slug.sh <text>: lower case, runs of spaces and punctuation to single dashes, no leading/trailing dash
printf '%s' "$1" | tr "[:upper:]" "[:lower:]" | tr -cs "[:alnum:]" "-" | sed 's/^-//; s/-$//'
echo
