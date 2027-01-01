@echo off
if not exist "%USERPROFILE%\Documents\wow-ai\bridge\config.json" echo Lance d'abord Installer.cmd.& pause & exit /b 1
call "%USERPROFILE%\Documents\wow-ai\bridge\start-window.cmd"
