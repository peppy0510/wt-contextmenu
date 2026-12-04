@echo off
setlocal EnableDelayedExpansion
set "WD="
set /p WD=< "%TEMP%\wtcwd.tmp"
for /l %%i in (1,1,16) do if defined WD if "!WD:~-1!"==" " set "WD=!WD:~0,-1!"
if defined WD set "WD=!WD:"=!"
if defined WD set "WD=!WD:\;=;!"
if not defined WD set "WD=%USERPROFILE%"
if not "!WD:~0,2!"=="\\" if not exist "!WD!\" set "WD=%USERPROFILE%"
"%LOCALAPPDATA%\Microsoft\WindowsApps\wt.exe" -d "!WD:;=\;!\."
