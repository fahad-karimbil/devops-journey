#!/bin/bash
set -u

check_site() {
  local url="$1"
  local code
  code=$(curl -L -o /dev/null -s -w "%{http_code}" --max-time 10 "$url" || echo "000")
  if [[ "$code" == "200" ]]; then
    echo "OK   $code  $url"
  else
    echo "FAIL $code  $url"
  fi
}

if [[ $# -gt 0 ]]; then
  sites=("$@")
else
  sites=("https://example.com" "https://github.com" "https://google.com")
fi

for site in "${sites[@]}"; do
  check_site "$site"
done
