@echo off
title Shoshan Scale - Monitor
color 0E
cd /d "D:\XAMPP\htdocs\710"

:: التحقق إذا كان السيرفر يعمل
tasklist /FI "IMAGENAME eq node.exe" 2>NUL | find /I /N "node.exe">NUL
if "%ERRORLEVEL%"=="0" (
    echo [%date% %time%] Server is running...
) else (
    echo [%date% %time%] Server is NOT running! Starting...
    start "" "D:\XAMPP\htdocs\710\Start_Server.bat"
)