@echo off
title Cleaning Up Unused Project Files
echo Deleting unused project files (student and old bus/profile pages) from the project...

:: Delete student files if they exist
if exist "%~dp0lib\models\student.dart" (
    del "%~dp0lib\models\student.dart" /f /q
    echo Deleted: lib/models/student.dart
)
if exist "%~dp0lib\pages\student_list_page.dart" (
    del "%~dp0lib\pages\student_list_page.dart" /f /q
    echo Deleted: lib/pages/student_list_page.dart
)
if exist "%~dp0lib\pages\student_detail_page.dart" (
    del "%~dp0lib\pages\student_detail_page.dart" /f /q
    echo Deleted: lib/pages/student_detail_page.dart
)
if exist "%~dp0lib\pages\student_avatar_page.dart" (
    del "%~dp0lib\pages\student_avatar_page.dart" /f /q
    echo Deleted: lib/pages/student_avatar_page.dart
)

:: Delete old bus files if they exist
if exist "%~dp0lib\models\bus.dart" (
    del "%~dp0lib\models\bus.dart" /f /q
    echo Deleted: lib/models/bus.dart
)
if exist "%~dp0lib\pages\bus_list_page.dart" (
    del "%~dp0lib\pages\bus_list_page.dart" /f /q
    echo Deleted: lib/pages/bus_list_page.dart
)
if exist "%~dp0lib\pages\bus_detail_page.dart" (
    del "%~dp0lib\pages\bus_detail_page.dart" /f /q
    echo Deleted: lib/pages/bus_detail_page.dart
)
if exist "%~dp0lib\pages\bus_avatar_page.dart" (
    del "%~dp0lib\pages\bus_avatar_page.dart" /f /q
    echo Deleted: lib/pages/bus_avatar_page.dart
)

:: Delete profile page if it exists
if exist "%~dp0lib\pages\profile_page.dart" (
    del "%~dp0lib\pages\profile_page.dart" /f /q
    echo Deleted: lib/pages/profile_page.dart
)

echo.
echo Clean up complete! All unused files are removed.
pause
