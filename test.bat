@echo off
REM Local testing script for MERN application

echo ================================================
echo MERN App Local Testing Script
echo ================================================

REM Check if Node.js is installed
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo X Node.js is not installed. Please install Node.js 18+ first.
    exit /b 1
)

for /f "tokens=*" %%i in ('node --version') do set NODE_VERSION=%%i
for /f "tokens=*" %%i in ('npm --version') do set NPM_VERSION=%%i

echo + Node.js version: %NODE_VERSION%
echo + npm version: %NPM_VERSION%

REM Check if .env file exists
echo.
echo Checking configuration...
if not exist "server\.env" (
    echo X .env file not found in server directory
    echo   Please create one using: copy server\.env.example server\.env
    exit /b 1
)
echo + .env file found

echo.
echo ================================================
echo Starting MERN Application
echo ================================================
echo.

cd server
echo Starting Express server...
call npm start
