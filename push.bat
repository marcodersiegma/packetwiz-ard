
@echo off
title CreateAero - GitHub Push
cd /d "%USERPROFILE%\Desktop\packetwiz-ard"

echo.
echo ================================
echo    CreateAero - GitHub Push
echo ================================
echo.

echo [1/4] Git Repository pruefen...
git status
if errorlevel 1 goto error

echo.
echo [2/4] Aenderungen hinzufuegen...
git add .
if errorlevel 1 goto error

echo.
echo [3/4] Commit erstellen...
git diff --cached --quiet
if errorlevel 1 (
    git commit -m "Update modpack"
    if errorlevel 1 goto error
) else (
    echo Keine neuen Aenderungen vorhanden.
)

echo.
echo [4/4] Zu GitHub pushen...
git push
if errorlevel 1 goto error

echo.
echo ================================
echo       PUSH ERFOLGREICH!
echo ================================
pause
exit /b 0

:error
echo.
echo FEHLER! Vorgang abgebrochen.
pause
exit /b 1
