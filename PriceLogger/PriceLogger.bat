@echo off
rem Forever Gold Assistant price logger for Windows. Double-click to open the tray app
rem (PriceLoggerTray.ps1); running it again restarts the tray app. In a Command Prompt: PriceLogger.bat check|log ["WoW folder"]
setlocal EnableExtensions
set "HERE=%~dp0"
set "SCRIPT=%HERE%fga_price_logger.py"
set "MODE=%~1"

call :find_python
if not defined PY goto no_python
if /i "%MODE%"=="check" goto console
if /i "%MODE%"=="log" goto console
if defined MODE goto usage
rem Through a headless console host: Windows Terminal ignores -WindowStyle Hidden and
rem would keep a powershell.exe window open for as long as the tray app runs.
set "CONHOST=%SystemRoot%\System32\conhost.exe"
if exist "%CONHOST%" start "" "%CONHOST%" --headless powershell.exe -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File "%HERE%PriceLoggerTray.ps1"
if not exist "%CONHOST%" start "" powershell.exe -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File "%HERE%PriceLoggerTray.ps1"
goto end

:console
rem With no folder given, the logger uses the one saved by the tray app, then looks for WoW.
set "WOW=%~2"
if not defined WOW goto console_run
set "WOW=%WOW:"=%"
rem A trailing backslash would escape the closing quote below.
if "%WOW:~-1%"=="\" set "WOW=%WOW%."
:console_run
set "EXTRA="
if /i "%MODE%"=="check" set "EXTRA=--inspect"
if defined WOW "%PY%" "%SCRIPT%" --wow "%WOW%" %EXTRA%
if not defined WOW "%PY%" "%SCRIPT%" %EXTRA%
goto end

:usage
echo Usage: PriceLogger.bat [check^|log] ["World of Warcraft folder"]
echo With no arguments it opens the tray app.
goto end

:no_python
echo Python 3.8 or later is needed and wasn't found.
if defined MODE goto end
where winget >nul 2>&1 || goto no_winget
choice /c YN /m "Install Python now with winget (Windows' own app installer)"
if errorlevel 2 goto end
winget install -e --id Python.Python.3.12 --scope user --accept-package-agreements --accept-source-agreements
echo.
echo When it has finished, close this window and double-click PriceLogger.bat again.
pause
goto end

:no_winget
echo Install it from https://www.python.org/downloads/ (tick "Add python.exe to PATH"),
echo then double-click PriceLogger.bat again.
pause
goto end

:find_python
set "PY="
for /f "usebackq delims=" %%P in (`py -3 -c "import sys; print(sys.executable) if sys.version_info >= (3, 8) else sys.exit(1)" 2^>nul`) do set "PY=%%P"
if defined PY goto :eof
for /f "usebackq delims=" %%P in (`python -c "import sys; print(sys.executable) if sys.version_info >= (3, 8) else sys.exit(1)" 2^>nul`) do set "PY=%%P"
if defined PY goto :eof
rem A Python installed since you signed in isn't on this window's PATH yet.
for /d %%D in ("%LOCALAPPDATA%\Programs\Python\Python3*") do if not defined PY call :probe_python "%%D\python.exe"
goto :eof

:probe_python
if not exist "%~1" goto :eof
for /f "usebackq delims=" %%P in (`call "%~1" -c "import sys; print(sys.executable) if sys.version_info >= (3, 8) else sys.exit(1)" 2^>nul`) do set "PY=%%P"
goto :eof

:end
endlocal
