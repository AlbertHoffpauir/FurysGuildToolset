@echo off
rem Fury's Guild Toolset - Calendar helper. Double-click to read your sesh calendar now.
title Fury's Guild Toolset - Calendar helper
set "PS1=%~dp0FurysGuildToolsetCalendar.ps1"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%PS1%"
echo.
echo   1  Run by itself every 15 minutes (and when you sign in to Windows)
echo   2  Stop running by itself
echo   3  Sign in to sesh (reads sign-ups; renew every 7 days)
echo   4  Forget the sesh sign-in
echo   5  Close
echo.
choice /c 12345 /n /m "Pick 1-5: "
if errorlevel 5 goto :eof
if errorlevel 4 (
  powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%PS1%" -SignOut
  pause
  goto :eof
)
if errorlevel 3 (
  powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%PS1%" -SignIn
  powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%PS1%"
  pause
  goto :eof
)
if errorlevel 2 (
  powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%PS1%" -Uninstall
  pause
  goto :eof
)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%PS1%" -Install
pause
