@echo off
REM Script to run both frontend and backend
REM This will open two command prompts - one for each service

echo Starting SMO System...
echo ======================

echo Opening backend server in new window...
start "SMO Backend" cmd /k "cd smo_springboot && mvnw.cmd spring-boot:run"

timeout /t 5 /nobreak >nul

echo Opening frontend application...
cd smo_flutter
flutter run

echo.
echo Both services should now be running.
echo Backend: http://localhost:8080
echo Frontend: Flutter application on your device/emulator