@echo off
REM Opens N incognito Chrome tabs of the URL in urls.txt.
REM Any arguments are passed through, e.g.:  OPEN.bat -n 10 -u https://www.costco.com/...
cd /d "%~dp0"

REM Try "python", then the "py" launcher, then Anaconda. Each one is test-run instead of just
REM looked up, because Windows ships a fake python.exe that only opens the Microsoft Store.
python --version >nul 2>nul
if not errorlevel 1 (
    python "%~dp0open_tabs.py" %*
    goto done
)
py -3 --version >nul 2>nul
if not errorlevel 1 (
    py -3 "%~dp0open_tabs.py" %*
    goto done
)
if exist "%USERPROFILE%\anaconda3\python.exe" (
    "%USERPROFILE%\anaconda3\python.exe" "%~dp0open_tabs.py" %*
    goto done
)
echo Could not find Python 3. Install it from https://www.python.org/downloads/
cmd /c exit 1

:done
if errorlevel 1 pause
