# PowerShell Script to Validate and Optionally Map a Shared Drive

# Step 1: Prompt for the shared drive path
$sharedDrivePath = Read-Host "Enter the shared drive path (e.g., \\server\share)"

# Step 2: Reset any existing connections to the shared drive
Write-Host "Resetting any existing connections to $sharedDrivePath..."
net use $sharedDrivePath /delete /yes > $null 2>&1

# Step 3: Test access to the shared drive
Write-Host "Testing access to $sharedDrivePath..."
if (Test-Path $sharedDrivePath) {
    Write-Host "Access to the shared drive is successful." -ForegroundColor Green
} else {
    Write-Host "Access to the shared drive failed." -ForegroundColor Red
    exit
}

# Step 4: Ask if the user wants to map the drive
$mapDrive = Read-Host "Do you want to map this shared drive? (yes/no)"

if ($mapDrive -eq "yes") {
    # Step 5: Prompt for a drive letter
    $driveLetter = Read-Host "Enter the drive letter you want to use (e.g., Z:)"
    
    # Map the drive
    Write-Host "Mapping $sharedDrivePath to $driveLetter..."
    net use $driveLetter $sharedDrivePath /persistent:no
    # Open File Explorer to show the mapped drive
    Start-Process "explorer.exe" $driveLetter
} else {
    Write-Host "Drive mapping skipped."
}
