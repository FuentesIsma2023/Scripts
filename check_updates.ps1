$UpdateSession = New-Object -ComObject Microsoft.Update.Session
$UpdateSearcher = $UpdateSession.CreateUpdateSearcher()
$SearchResult = $UpdateSearcher.Search("Installed=0 and Type='Software'")

if ($SearchResult.Updates.Count -gt 0) {
	Write-Host "There are pending updates. Installing..."
	$Downloader = $UpdateSession.CreateUpdateDownloader()
	$Downloader.Updates = $SearchResult.Updates
	$Downloader.Download()
	
	$Installer = $UpdateSession.CreateUpdateInstaller()
	$Installer.Updates = $SearchResult.Updates
	$InstallationResult = $Installer.Install()
	
	Write-Host "Updates installed. Result code: $($InstallationResult.ResultCode)"
} else {
	Write-Host "There are no pending updates"
}

	