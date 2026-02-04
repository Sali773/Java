@echo off
echo =========================================
echo Restarting CarHub Application
echo =========================================

echo.
echo Step 1: Killing any existing Java processes on port 8080...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :8080 ^| findstr LISTENING') do (
    echo Killing process %%a
    taskkill /F /PID %%a 2>nul
)

echo.
echo Step 2: Starting CarHub application...
start "CarHub Server" cmd /c "gradlew.bat bootRun"

echo.
echo Waiting 20 seconds for application to start...
timeout /t 20 /nobreak

echo.
echo Step 3: Running API tests...
echo =========================================
call test-api.bat

echo.
echo =========================================
echo Done!
echo =========================================
pause
