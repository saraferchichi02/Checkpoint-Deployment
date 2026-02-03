@echo off
REM Build and prepare for Azure deployment

echo ================================
echo MERN App Azure Deployment Script
echo ================================

REM Install server dependencies
echo.
echo Step 1: Installing server dependencies...
cd server
call npm install
cd ..

REM Install client dependencies
echo.
echo Step 2: Installing client dependencies...
cd client
call npm install

REM Build React app for production
echo.
echo Step 3: Building React frontend...
call npm run build

cd ..

REM Copy build files to server public directory
echo.
echo Step 4: Copying build files...
if not exist "server\public" mkdir server\public

REM Copy the built files
xcopy /E /I /Y client\build server\public 2>nul

echo.
echo ================================
echo Build completed successfully!
echo ================================
echo.
echo Next steps:
echo 1. Update your .env file in the server directory with:
echo    - MONGODB_URI: Your MongoDB Atlas connection string
echo    - PORT: 5000 (or your preferred port)
echo.
echo 2. Test locally:
echo    cd server ^&^& npm start
echo.
echo 3. Deploy to Azure:
echo    git add .
echo    git commit -m "Prepare for Azure deployment"
echo    git push azure main
echo.
pause
