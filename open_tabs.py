"""Open N tabs of the same URL in a single incognito Chrome window.

The URL is read from urls.txt (first non-blank line) next to this script.

Usage:
    python open_tabs.py                      # 10 tabs of the URL in urls.txt
    python open_tabs.py -n 5                 # 5 tabs
    python open_tabs.py -u https://... -n 5  # override urls.txt
"""

import argparse
import os
import shutil
import subprocess
import sys

URL_FILE = os.path.join(os.path.dirname(os.path.abspath(__file__)), "urls.txt")
DEFAULT_N = 10

CHROME_CANDIDATES = [
    os.path.expandvars(r"%ProgramFiles%\Google\Chrome\Application\chrome.exe"),
    os.path.expandvars(r"%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"),
    os.path.expandvars(r"%LocalAppData%\Google\Chrome\Application\chrome.exe"),
    # macOS
    "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome",
    os.path.expanduser("~/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"),
]


def find_chrome() -> str:
    for path in CHROME_CANDIDATES:
        if os.path.isfile(path):
            return path
    for name in ("chrome", "chrome.exe", "google-chrome"):
        found = shutil.which(name)
        if found:
            return found
    sys.exit("Could not find Google Chrome. Edit CHROME_CANDIDATES in open_tabs.py.")


def read_url_file() -> str:
    try:
        with open(URL_FILE, encoding="utf-8-sig") as f:
            for line in f:
                line = line.strip()
                if line and not line.startswith("#"):
                    return line
    except FileNotFoundError:
        sys.exit(f"URL file not found: {URL_FILE}")
    sys.exit(f"No URL found in {URL_FILE}")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("-n", "--num-tabs", type=int, default=DEFAULT_N,
                        help=f"number of tabs to open (default {DEFAULT_N})")
    parser.add_argument("-u", "--url",
                        help="URL to open in every tab (default: read from urls.txt)")
    args = parser.parse_args()

    if args.num_tabs < 1:
        sys.exit("--num-tabs must be at least 1")
    if not args.url:
        args.url = read_url_file()

    chrome = find_chrome()
    # Passing several URLs in one invocation opens them as tabs in one new
    # incognito window (or the existing incognito window if one is open).
    cmd = [chrome, "--incognito", "--new-window"] + [args.url] * args.num_tabs
    subprocess.Popen(cmd)
    print(f"Opened {args.num_tabs} incognito tab(s) of {args.url}")


if __name__ == "__main__":
    main()
