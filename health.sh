#!/bin/bash
# Usage: ./health.sh <url> [url...]
if [ $# -eq 0 ]; then
  echo "Usage: $0 <url> [url...]"
  exit 1
fi

failed=0
for url in "$@"; do
  code=$(curl -sL -o /dev/null -w "%{http_code}" --max-time 5 "$url")
  if [ "$code" = "200" ]; then
    echo "$(date '+%F %T') UP   $url"
  else
    echo "$(date '+%F %T') DOWN $url (got: $code)"
    failed=1
  fi
done
exit $failed
