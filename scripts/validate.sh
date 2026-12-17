#!/bin/bash
# Fail the deployment if the page is not being served.
# The site listens on IPv4 only, so use 127.0.0.1 (localhost can resolve to ::1).
sleep 2
if curl -fsS http://127.0.0.1/ | grep "23MDBCS341"; then
  echo "Validation passed"
  exit 0
fi

echo "Validation failed. Titles served on each address:"
for url in http://127.0.0.1/ http://localhost/ "http://[::1]/"; do
  echo "$url -> $(curl -sS "$url" 2>&1 | grep -iE '<title>|curl:')"
done
exit 1
