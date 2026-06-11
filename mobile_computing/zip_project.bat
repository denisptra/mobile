@echo off
title Packaging navigasi_3_halaman_deni.zip
echo Packaging Flutter Project...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0zip_project.ps1"
echo.
echo Process complete. Press any key to exit.
pause > nul
