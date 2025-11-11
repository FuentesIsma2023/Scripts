#Script to open applications

Write-Host "Launching Applications..."

#1. Opening Browsers
Start-Process -FilePath "Chrome.exe"

#2. Opening the calculator
Start-Process -FilePath "calc.exe"

#3. Opening NotePad
Start-Process -FilePath "Notepad"

#4. Opening Excel
Start-Process -FilePath "Excel"

#4. Opening Firefox
Start-Process -FIlePath "Firefox"

#5. Opening Edge
Start-Process -FilePath "Microsoft Edge"

#6. Opening Slack
Start-Process "C:\Program Files\Slack\slack" "Slack"

#7. Opening Outlook
Start-Process -FilePath "Outlook"

#8. Opening File Explorer
Start-Process -FilePath "Explorer"