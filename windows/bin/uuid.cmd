@echo off
powershell -NoProfile -ExecutionPolicy Bypass ^
    -File "%~dp0..\ps\uuid.ps1" %*
