# =======================================================
# Opening Apps Automation-Script
# Autor: Ismael
# Date: October 1st 2025
# Descriptión: Open a determined list of applications
# =======================================================

# 1. Define the list of applications that we want to open
$AppsToOpen = @(
	"Outlook"
	"C:\Program Files\Slack\slack"
	"Chrome"
	"Firefox"
	"Explorer"
	"Notepad"
	"Excel"
	"Teams"
	"C:\Program Files\Zoom\bin\Zoom"
	"Notepad++"
)

Write-Host " ---Opening Applications Process Running --- "

# Iterating over the lsit and opening each Application
foreach ($App in $AppsToOpen) {
	Write-Host "Opening the app: $($App)..." -ForegroundColor Yellow
	
	# The cmdlet Start-Process starts the executable
	Start-Process -FilePath $App
	
	# Optional: Make a pause between openings for estability
	Start-Sleep -Seconds 1
}

Write-Host "--- All the applications open ---" -ForegroundColor Green
