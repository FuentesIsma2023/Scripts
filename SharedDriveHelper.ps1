# Author: Ismael
# Script: Shared Drive Security Groups and Mapping Helper
# Description: Automates the process of listing AD groups with their permissions, 
# and generating a ready-to-use .txt file with security info + customer email instructions

# --- Execution Policy Check ---
$currentPolicy = Get-ExecutionPolicy
if ($currentPolicy -ne 'RemoteSigned') {
    Write-Host "Current Execution Policy is '$currentPolicy'. Changing to 'RemoteSigned'..."
    Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force
    Write-Host "Execution Policy updated to 'RemoteSigned'."
}

# Ask user for the shared drive path
$sharedDrivePath = Read-Host "Being careful with the spaces please Enter the full path of the shared drive (e.g., \\server\share\folder)"

# Define output folder and ensure it exists
$outputDir = "$env:USERPROFILE\Documents\sd-sg-lists"
if (!(Test-Path -Path $outputDir)) {
    New-Item -ItemType Directory -Path $outputDir | Out-Null
}

# Create a safe file name (replace \ with _ )
$safeName = $sharedDrivePath -replace '\\', '_'
$outputFile = "$outputDir\$safeName-segGroupsList.txt"

# --- Step 1: Check if drive is already mapped ---
$mappedDrives = Get-PSDrive -PSProvider FileSystem | Where-Object { $_.DisplayRoot -eq $sharedDrivePath }

if (-not $mappedDrives) {
    Write-Host "Drive is not mapped. Mapping it now..."
    $letters = [char[]](90..65) # Z-A
    foreach ($letter in $letters) {
        if (-not (Get-PSDrive -Name $letter -ErrorAction SilentlyContinue)) {
            New-PSDrive -Name $letter -PSProvider FileSystem -Root $sharedDrivePath -Persist | Out-Null
            Write-Host "Mapped drive to letter $letter"
            $driveLetter = $letter
            break
        }
    }
} else {
    Write-Host "Drive is already mapped to: $($mappedDrives.Name)"
    $driveLetter = $mappedDrives.Name
}

# --- Step 2: Retrieve security groups and permissions ---
Write-Host "Retrieving security groups and permissions..."
$acl = Get-Acl $sharedDrivePath

$results = foreach ($access in $acl.Access) {
    [PSCustomObject]@{
        Identity = $access.IdentityReference
        FileSystemRights = $access.FileSystemRights
        AccessControlType = $access.AccessControlType
    }
}

# --- Step 3: Export results to file ---
$result = @()

$result += "Security Groups and Permissions for $sharedDrivePath"
$result += "-------------------------------------------------------"

foreach ($r in $results | Sort-Object AccessControlType, Identity) {
    $result += "Identity: $($r.Identity)"
    $result += "Permissions: $($r.FileSystemRights)"
    $result += "Access Type: $($r.AccessControlType)"
    $result += ""
}
$result += ""  # Blank line before email template

# Step 4: Email Template for the customer
$emailTemplateCustomer = @"
_________________________________________________________
EMAIL TEMPLATE TO CUSTOMER
_________________________________________________________
Dear Customer,

You have been successfully added to the security group with the corresponding permissions that grants you access to the shared drive: $sharedDrivePath

To map the shared drive on your computer, please follow these steps carefully:

1. Open 'File Explorer'.
2. In the left panel, select 'This PC'.
3. On the top menu, click 'Map Network Drive'.
4. Choose an available drive letter.
5. In the 'Folder' field, copy and paste this exact path: $sharedDrivePath
6. Click 'Finish'.

Best regards,
Ismael Najera
Jr. Technical Support Analyst
"@

$result += $emailTemplateCustomer

# Step 4.1: Email Template for the POC
$emailTemplatePOC = @"
_________________________________________________________
EMAIL TEMPLATE TO POC
_________________________________________________________
Hi there,

I hope you're doing well.

I’m reaching out to request your approval to add a user to the shared drive: $sharedDrivePath. The customer has requested access, but as per our internal procedures, we cannot proceed without your explicit authorization.

Please confirm if we are allowed to grant access to this user. Once approved, we will proceed accordingly.

Thank you for your support.

Best regards,
Ismael Najera
Jr. Technical Support Analyst
"@

$result += $emailTemplatePOC

# --- Step 5: Save file and open automatically ---
Set-Content -Path $outputFile -Value $result -Encoding UTF8
Invoke-Item $outputFile