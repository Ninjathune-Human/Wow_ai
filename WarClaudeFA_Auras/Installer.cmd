@echo off
setlocal
title Installation WarClaude
for %%I in ("%~dp0..") do set "ADDONS=%%~fI"
for %%I in ("%ADDONS%\..\..") do set "CLIENT=%%~fI"
set "ZIP=%TEMP%\ForeverAuras-1.4.87.zip"
set "SHA=95db85956ca451636efd220d9f027d19699aa0a0cdc2f0ae09998a490e2723b8"
set "CHAT=%USERPROFILE%\Documents\wow-ai"
set "CHATREV=6a2f24ffd0ff3dde4965a40ce6748fd81073d4a3"

if not exist "%ADDONS%\WarClaudeFA\WarClaudeFA.toc" echo WarClaudeFA introuvable dans "%ADDONS%".& goto fail
tasklist /fi "imagename eq Wow.exe" | find /i "Wow.exe" >nul && echo Ferme World of Warcraft puis relance ce fichier.&& goto fail

echo 1/2 ForeverAuras 1.4.87
if exist "%ADDONS%\ForeverAuras\ForeverAuras.toc" echo     Deja installe, conserve.& goto chat
curl.exe -fL -o "%ZIP%" https://github.com/neroxrw/foreverauras/releases/download/1.4.87/ForeverAuras-1.4.87.zip || goto fail
certutil -hashfile "%ZIP%" SHA256 | find /i "%SHA%" >nul || (echo Fichier telecharge non conforme, rien n'a ete installe.& goto fail)
"%SystemRoot%\System32\tar.exe" -xf "%ZIP%" -C "%ADDONS%" || goto fail
del "%ZIP%"

:chat
echo 2/2 Chat en jeu wow-ai
where node >nul 2>nul || (echo     Node.js introuvable : WarClaude marchera, pas le chat.& goto done)
where git >nul 2>nul || (echo     Git introuvable : WarClaude marchera, pas le chat.& goto done)
if exist "%CHAT%\setup.js" goto setup
git clone -q https://github.com/chelinho139/wow-ai "%CHAT%" || goto fail
git -C "%CHAT%" checkout -q -B main %CHATREV% || goto fail
:setup
set "NEWCFG="
if not exist "%CHAT%\bridge\config.json" set "NEWCFG=1"
node "%CHAT%\setup.js" --wow "%CLIENT%" --project "%ADDONS%\WarClaudeFA_Auras" || goto fail
if defined NEWCFG node "%~dp0restreindre.js" "%CHAT%\bridge\config.json" || goto fail

:done
echo.
echo Termine. Lance WoW, puis tape /warclaude on et /reload.
echo Pour le chat en jeu : ouvre "Lancer le chat.cmd" puis tape /wow-ai.
pause
exit /b 0

:fail
echo.
echo Installation interrompue.
pause
exit /b 1
