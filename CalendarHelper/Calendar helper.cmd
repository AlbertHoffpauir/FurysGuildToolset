@echo off
rem Fury's Guild Toolset - Calendar helper. Double-click to read your sesh calendar now.
title Fury's Guild Toolset - Calendar helper
set "PS1=%~dp0FurysGuildToolsetCalendar.ps1"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%PS1%"
echo.
echo   1  Run by itself every 15 minutes (and when you sign in to Windows)
echo   2  Stop running by itself
echo   3  Close
echo.
choice /c 123 /n /m "Pick 1, 2 or 3: "
if errorlevel 3 goto :eof
if errorlevel 2 (
  powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%PS1%" -Uninstall
  pause
  goto :eof
)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%PS1%" -Install
pause
