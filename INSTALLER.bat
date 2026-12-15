@echo off
setlocal
title Installation - Galou Full Catering
cd /d "%~dp0"
echo.
echo  Galou Full Catering - installation
echo.
if not exist "app\index.html" goto notextracted
set "ROOT=%LOCALAPPDATA%\GalouFullCatering"
if not exist "%ROOT%\App" mkdir "%ROOT%\App"
if not exist "%ROOT%\Data" mkdir "%ROOT%\Data"
xcopy "app" "%ROOT%\App" /E /I /Y /Q >nul
if errorlevel 1 goto copyfail
copy /Y "uninstall.vbs" "%ROOT%\uninstall.vbs" >nul
cscript //nologo "%~dp0install.vbs" "%ROOT%"
if errorlevel 1 goto vbsfail
exit /b 0

:notextracted
echo  Ce fichier doit etre lance depuis le dossier EXTRAIT.
echo.
echo  Faites un clic droit sur le fichier zip, puis "Extraire tout"
echo  (avec WinRAR : "Extraire ici"), ouvrez le dossier obtenu
echo  et relancez INSTALLER.bat.
echo.
pause
exit /b 1

:copyfail
echo  La copie des fichiers a echoue (acces refuse ?).
echo  Utilisez plutot Lancer-Galou.bat, qui n'installe rien.
echo.
pause
exit /b 1

:vbsfail
echo.
echo  La creation du raccourci a echoue sur cet ordinateur.
echo  Utilisez Lancer-Galou.bat (aucune installation necessaire),
echo  ou suivez la methode manuelle du fichier LISEZ-MOI.txt.
echo.
pause
exit /b 1
