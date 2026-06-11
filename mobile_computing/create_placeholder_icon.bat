@echo off
title Creating Placeholder App Icon
echo Generating assets/icon/app_icon.png...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0create_placeholder_icon.ps1"
echo.
echo Process complete. Press any key to exit.
pause > nul
