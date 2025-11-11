@echo off

echo Verifying pending updates...

:: Wait for the PowerShell script conclusion
start /wait powershell -ExecutionPolicy Bypass -File "C:\Users\inajera\OneDrive - Warner Bros. Discovery\Desktop\Desktop-Scripts\check_updates.ps1"

echo Verification complete, opening Notion...

::Opening Notion
start "" "C:\Users\inajera\AppData\Local\Programs\Notion\Notion"