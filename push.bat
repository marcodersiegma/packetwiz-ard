
@echo off
title CreateAero - Packwiz GitHub Updater

echo.
echo ==================================
echo     CreateAero - Packwiz Updater
echo ==================================
echo.

echo [1/5] Packwiz Index aktualisieren...
cd /d "%~dp0CreateAero-Packwiz"

packwiz refresh
if errorlevel 1 goto error

echo.
echo [2/5] Zum GitHub Repository wechseln...
cd /d "%~dp0"

echo.
echo [3/5] Git Status...
git status
if errorlevel 1 goto error

echo.
echo [4/5] Aenderungen committen...
git add .
if errorlevel 1 goto error

git diff --cached --quiet
if errorlevel 1 (
    git commit -m "Update modpack and index"
    if errorlevel 1 goto error
) else (
    echo Keine neuen Aenderungen vorhanden.
)

echo.
echo [5/5] Zu GitHub pushen...
git push
if errorlevel 1 goto error

echo.
echo ==================================
echo       UPDATE ERFOLGREICH!
echo ==================================
echo.
pause
exit /b 0

:error
echo.
echo ==================================
echo          FEHLER!
echo ==================================
echo.
pause
exit /b 1
