#!/bin/bash
# macOS launcher: opens N incognito Chrome tabs of the URL in urls.txt. Needs no Python
# (Windows uses OPEN.bat + open_tabs.py). Double-click in Finder, or run from Terminal, e.g.:
#   ./OPEN.command -n 10 -u https://www.costco.com/...
cd "$(dirname "$0")" || exit 1

fail() {
  echo "$1"
  read -n 1 -s -r -p "Press any key to close..."
  echo
  exit 1
}

n=10
url=""
while [ $# -gt 0 ]; do
  case "$1" in
    # Check the value is there: with nothing after the option, "shift 2" fails without
    # shifting and the loop would never end.
    -n|--num-tabs) [ $# -ge 2 ] || fail "$1 needs a number after it"; n="$2"; shift 2 ;;
    -u|--url) [ $# -ge 2 ] || fail "$1 needs a URL after it"; url="$2"; shift 2 ;;
    *) fail "Unknown option: $1   (use -n NUMBER and/or -u URL)" ;;
  esac
done

case "$n" in ''|*[!0-9]*) fail "-n needs a whole number, got: $n" ;; esac
n=$((10#$n))  # read as base 10, so a leading 0 (e.g. 08) isn't taken as octal
[ "$n" -ge 1 ] || fail "-n must be at least 1"

if [ -z "$url" ]; then
  [ -f urls.txt ] || fail "urls.txt not found in $(pwd)"
  # First line that isn't blank or a # comment (ignores a Windows BOM / CRLF line endings).
  url=$(LC_ALL=C sed -e $'1s/^\xEF\xBB\xBF//' -e $'s/\r$//' \
        -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//' urls.txt | grep -v -e '^$' -e '^#' | head -n 1)
  [ -n "$url" ] || fail "No URL found in urls.txt"
fi

urls=()
for ((i = 0; i < n; i++)); do urls+=("$url"); done
# -n starts a fresh Chrome process so the arguments aren't dropped when Chrome is already
# open; Chrome then hands them to the running Chrome as one new incognito window.
open -na "Google Chrome" --args --incognito --new-window "${urls[@]}" \
  || fail "Could not start Google Chrome. Is it installed in Applications?"
echo "Opened $n incognito tab(s) of $url"
