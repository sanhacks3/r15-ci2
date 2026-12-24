#!/usr/bin/env bash
# slug.sh <text>: lower case, spaces and punctuation to dashes
# slugfix-2368f9ce
echo "$1" | tr "[:upper:]" "[:lower:]" | tr -cs "[:alnum:]" "-"
