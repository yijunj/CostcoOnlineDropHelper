# Costco Online Drop Helper

Opens one Costco product page in many tabs of a single incognito Chrome window. Each tab
can get its own place in Costco's queue during a drop, so more tabs give you more chances at a
good place.

It only opens tabs. It does not click, solve captchas, add items to your cart or check out.

## Files

| File | What it does |
|---|---|
| `urls.txt` | The product page to open. The first line that is not blank and does not start with `#` is used. |
| `OPEN.bat` | Windows launcher. Double-click it. It runs `open_tabs.py` with Python. |
| `OPEN.command` | macOS launcher. Double-click it in Finder. It does not need Python. |
| `open_tabs.py` | The Windows script (it also runs on macOS). Finds Chrome and opens the tabs. |

## First-time setup

Do a test run on a normal day, not when a drop is starting. Your computer may show some
warnings the first time, and you don't want to deal with them while the waiting room is open.

### Windows

1. Install [Google Chrome](https://www.google.com/chrome/) if you don't have it.
2. Install Python 3 from <https://www.python.org/downloads/>. The default options are fine.
   Skip this if you already have Python or Anaconda. (`OPEN.bat` tries `python`, then the
   `py` launcher, then `%USERPROFILE%\anaconda3\python.exe`.)
3. Put the folder on your PC. If you got it as a .zip, right-click the .zip and choose
   **Extract All** first. `OPEN.bat` won't work from inside the .zip, because it can't find
   the other files there.
4. Double-click `OPEN.bat`. A black window may flash and close. That's normal. Chrome should
   then open with the tabs.
   - If Windows says **"Windows protected your PC"**, click **More info**, then **Run anyway**.
   - If it asks **"Are you sure you want to run this software?"**, click **Run**.
   - To stop these warnings for good, right-click `OPEN.bat`, choose **Properties**, tick
     **Unblock** at the bottom, and click **OK**. (The Unblock box only appears on files
     that were downloaded.)
   - If the window says **"Could not find Python 3"**, go back to step 2.

### Mac

The Mac launcher doesn't need Python. macOS is wary of scripts that came from someone else,
so the first run can take an extra step. You only have to do this once.

1. Install [Google Chrome](https://www.google.com/chrome/) in the Applications folder, if you
   don't have it.
2. Put the folder on your Mac, for example in Documents. If you got it as a .zip,
   double-click the .zip to unzip it first.
3. Double-click `OPEN.command`. A Terminal window opens, and Chrome should open with the tabs.
   When the Terminal window says *Process completed*, you can close it.
   - If macOS says the file **can't be opened**, or that **Apple could not verify** it, close
     the message. Don't choose Move to Trash. Open **System Settings > Privacy & Security**,
     scroll down to **Security**, and click **Open Anyway** next to the message about
     `OPEN.command`. Enter your Mac password if asked, then click **Open Anyway** again.
     After that, double-clicking works.
   - If it says you **don't have permission** or the *appropriate access privileges*: open
     **Terminal** (in Applications > Utilities), type `chmod +x ` with a space at the end,
     drag `OPEN.command` into the Terminal window, and press Return. Then double-click
     `OPEN.command` again.
   - If macOS asks whether Terminal can access files in a folder such as Documents or
     Downloads, click **Allow**.

If you are still stuck, run it from Terminal instead. That gets around both problems above.
Open Terminal, type `bash ` with a space at the end, drag `OPEN.command` into the window,
and press Return. You can add options at the end, for example ` -n 5`.

## Setting the product

Open `urls.txt` in a text editor (Notepad on Windows, TextEdit on Mac). Make the product you
want the only line without a `#` in front of it. Keep other products in the file as `#`
comments so you can switch between them quickly:

```
# 30th Celebration Ultra-Premium Collection 2-Pack
# https://www.costco.com/.product.2007501.html
https://www.costco.com/.product.4201063569.html
```

## Usage

Double-click `OPEN.bat` (Windows) or `OPEN.command` (macOS). This opens **10 tabs** of the
URL in `urls.txt`, in a new incognito window.

From a terminal you can change the number of tabs or the URL:

```
OPEN.bat -n 5                                    # 5 tabs
OPEN.bat -u https://www.costco.com/.product.XXXXXXX.html   # ignore urls.txt
python open_tabs.py -n 5 -u https://...          # same options, run the script directly
./OPEN.command -n 5                              # macOS
```

| Option | Meaning | Default |
|---|---|---|
| `-n`, `--num-tabs` | How many tabs to open | 10 |
| `-u`, `--url` | URL to open in every tab | first URL in `urls.txt` |

## How to use it during a drop

### How Costco drops work

A drop happens in three stages:

1. **Waiting room.** It opens about 20 minutes before the queue forms. Each tab that enters
   the waiting room shows a captcha.
2. **Queue.** When the queue forms, every tab in the waiting room that finished its captcha
   gets a random place in line.
3. **Your turn.** When a tab reaches the front of the line, you log in to a Costco account in
   that tab and buy.

**You have to be in the waiting room before the queue forms.** If you open the page after the
queue has formed, you have no real chance.

**A captcha that isn't finished in time times out, and that tab gets no place in the queue.**
You can't open a batch of tabs and leave them sitting there. You have to finish the captcha in
every tab yourself, one tab at a time. That is why the default is 10 tabs: it is about as many
as you can get through before the captchas start timing out.

**Each membership can buy the same item only once every 7 days.** So you need a different
account for each purchase. That creates one more problem. Your tabs reach the front at
different times, and all the tabs in the incognito window share one login. If you are still
logged in when the next tab's turn comes up, that tab is already logged in to the account that
just bought, and that account can't buy again. Logging out and logging in to a different
account in that tab loses its place in line. **So log out right after every purchase.**

### Steps

1. Before the drop, set the product in `urls.txt`.
2. Run `OPEN.bat` / `OPEN.command` once the waiting room is open, about 20 minutes before the
   queue forms. Don't wait for the queue to form.
3. Go through the tabs one at a time and finish the captcha in each one.
4. When the queue forms, each tab shows a queue ID and its place in line. Check the
   queue ID in every tab. **Tabs with the same queue ID share one place in line**, so keep one
   of them and close the others.
5. Keep the tabs that have different queue IDs open.
6. When a tab's turn comes up, log in with an account that hasn't bought this item in the
   last 7 days, and buy.
7. **Log out as soon as the purchase goes through**, before another tab's turn comes up.
8. When the next tab's turn comes up, log in with a different account and buy again.

If several tabs time out and the waiting room is still open, you can run the launcher again
for more tabs. If you keep losing tabs to timeouts before you get to them, open fewer tabs
with `-n`.

## Troubleshooting

- **"Could not find Google Chrome"**: Chrome isn't in a standard install location. Add its
  path to `CHROME_CANDIDATES` at the top of `open_tabs.py`.
- **"No URL found in urls.txt"**: every line in `urls.txt` is blank or starts with `#`.
  Remove the `#` from the product line you want.
- **The Windows window closes right away**: that means it worked. `OPEN.bat` stays open only if
  there was an error, so you can read the message.
- **Tabs went into an incognito window you already had open**: Chrome sometimes adds the tabs
  to an existing incognito window. Close all incognito windows before a drop, so you start
  logged out.
