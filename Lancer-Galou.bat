@echo off
setlocal
cd /d "%~dp0"
set "P=%~dp0app\index.html"
if not exist "%P%" goto noapp
set "URL=file:///%P:\=/%"
set "DATA=%LOCALAPPDATA%\GalouFullCatering\Data"
if not exist "%DATA%" mkdir "%DATA%"
set "BR="
if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" set "BR=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not defined BR if exist "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" set "BR=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if not defined BR if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" set "BR=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not defined BR if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" set "BR=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not defined BR if exist "%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe" set "BR=%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe"
if not defined BR goto nobrowser
start "" "%BR%" --app="%URL%" --user-data-dir="%DATA%" --no-first-run --no-default-browser-check
exit /b 0

:nobrowser
start "" "%P%"
exit /b 0

:noapp
echo  Le dossier "app" est introuvable a cote de ce fichier.
echo  Extrayez d'abord tout le contenu du zip, puis relancez.
echo.
pause
exit /b 1
