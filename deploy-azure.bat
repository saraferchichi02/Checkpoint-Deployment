@echo off
REM Azure deployment script using Azure CLI

echo ========================================
echo Azure Deployment Script
echo ========================================

REM Check if Azure CLI is installed
where az >nul 2>nul
if %errorlevel% neq 0 (
    echo X Azure CLI is not installed.
    echo   Install from: https://docs.microsoft.com/en-us/cli/azure/install-azure-cli
    exit /b 1
)

for /f "tokens=*" %%i in ('az --version 2^>^&1 ^| findstr "azure-cli"') do set AZ_VERSION=%%i
echo + %AZ_VERSION%

REM Variables
set RESOURCE_GROUP=mern-resource-group
set REGION=eastus

for /f "tokens=*" %%i in ('powershell -NoProfile -Command "Get-Random"') do set RANDOM_NUM=%%i
set APP_NAME=mern-app-%RANDOM_NUM%

echo.
echo ========================================
echo Creating Azure Resources
echo ========================================

REM Login to Azure
echo.
echo Step 1: Logging in to Azure...
call az login

REM Create resource group
echo.
echo Step 2: Creating resource group...
call az group create --name %RESOURCE_GROUP% --location %REGION%

REM Create App Service Plan
echo.
echo Step 3: Creating App Service Plan...
call az appservice plan create ^
  --name "%APP_NAME%-plan" ^
  --resource-group %RESOURCE_GROUP% ^
  --sku B1 ^
  --is-linux

REM Create Web App
echo.
echo Step 4: Creating Web App...
call az webapp create ^
  --resource-group %RESOURCE_GROUP% ^
  --plan "%APP_NAME%-plan" ^
  --name %APP_NAME% ^
  --runtime "NODE|18"

REM Configure deployment
echo.
echo Step 5: Configuring local Git deployment...
call az webapp deployment source config-local-git ^
  --resource-group %RESOURCE_GROUP% ^
  --name %APP_NAME%

echo.
echo ========================================
echo Deployment Configuration
echo ========================================
echo.
echo Web App Name: %APP_NAME%
echo Resource Group: %RESOURCE_GROUP%
echo.
echo Next steps:
echo 1. Copy the Git URL from above
echo 2. Add Azure remote: git remote add azure ^<GIT_URL^>
echo 3. Set environment variables in Azure Portal
echo 4. Push code: git push azure main
echo.
echo To view logs:
echo az webapp log tail --resource-group %RESOURCE_GROUP% --name %APP_NAME%
echo.
pause
