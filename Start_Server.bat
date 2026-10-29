@echo off
title Shoshan Scale - Server
color 0A
cls
echo ==========================================
echo   Starting Shoshan Scale Server...
echo   Auto-restart enabled on crash
echo ==========================================
echo.

cd /d "D:\XAMPP\htdocs\710"

:loop
echo [%date% %time%] Starting server...


echo Starting server with nodemon (auto-restart on crash)...
nodemon server.js

echo.
echo [%date% %time%] Server crashed! Restarting in 5 seconds...
echo Press Ctrl+C to stop completely
timeout /t 5 /nobreak
goto loop