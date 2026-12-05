
@echo off
title CreateAero - Packwiz GitHub Updater

echo.
echo ==================================
echo     CreateAero - Packwiz Updater
echo ==================================
echo.

set "SOURCE=C:\Users\marco\AppData\Roaming\ModrinthApp\profiles\Create Server 1.0.0\mods"
set "PACKWIZ=%~dp0CreateAero-Packwiz"
set "CLIENT_MODS=%PACKWIZ%\mods"

echo [1/5] Modrinth Mods synchronisieren...

if not exist "%SOURCE%" (
    echo FEHLER: Modrinth Mods-Ordner nicht gefunden!
    goto error
)

robocopy "%SOURCE%" "%CLIENT_MODS%" /E /PURGE
if errorlevel 8 goto error

echo.
echo [2/5] Packwiz Index aktualisieren...

cd /d "%PACKWIZ%"
packwiz.exe refresh
if errorlevel 1 goto error

echo.
echo [3/5] Git Repository wechseln...

cd /d "%~dp0"
if errorlevel 1 goto error

echo.
echo [4/5] Git Aenderungen committen...

git add .
if errorlevel 1 goto error

git diff --cached --quiet
if errorlevel 1 (
    git commit -m "Update mods and packwiz index"
    if errorlevel 1 goto error
) else (
    echo Keine neuen Aenderungen.
)

echo.
echo [5/5] Zu GitHub pushen...

git push
if errorlevel 1 goto error

echo.
echo ==================================
echo       UPDATE ERFOLGREICH!
echo ==================================
pause
exit /b 0

:error
echo.
echo ==================================
echo             FEHLER!
echo ==================================
pause
exit /b 1
