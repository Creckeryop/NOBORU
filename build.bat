@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\build-vpk.ps1"
exit /b %ERRORLEVEL%
