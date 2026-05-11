@echo off
chcp 65001 >nul
title LATOYA - Factory Report

echo.
echo  ================================
echo   LATOYA - Factory Report System
echo  ================================
echo.

:: Check Node.js
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo  [!] Node.js مش موجود - بيتفتح الموقع للتحميل...
    start https://nodejs.org
    pause
    exit
)

:: Install backend if needed
if not exist "%~dp0backend\node_modules" (
    echo  [1/2] تنزيل مكتبات Backend لأول مرة...
    cd /d "%~dp0backend"
    call npm install --silent
)

:: Install frontend if needed
if not exist "%~dp0frontend\node_modules" (
    echo  [2/2] تنزيل مكتبات Frontend لأول مرة...
    cd /d "%~dp0frontend"
    call npm install --silent
)

:: Start backend in background
echo  تشغيل Backend...
cd /d "%~dp0backend"
start "LATOYA-Backend" /min cmd /c "node server.js"
timeout /t 3 /nobreak >nul

:: Start frontend
echo  تشغيل الموقع...
echo.
echo  ================================
echo   الموقع شغال على:
echo   http://localhost:3000
echo  ================================
echo.
echo  ملحوظة: متقفلش الشاشة دي
echo.
cd /d "%~dp0frontend"
start "" "http://localhost:3000"
call npm start

