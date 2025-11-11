# Output file
$outputFile = "$env:USERPROFILE\Desktop\MappedDrives_SecurityGroups.txt"

# Get current date and time
$timestamp = Get-Date -Format "MM/dd/yyyy HH:mm"

# Get mapped drives
$mappedDrives = Get-PSDrive -PSProvider FileSystem | Where-Object { $_.DisplayRoot }

# Initialize results
$result = @()
$result += "Mapped Shared Drives and Security Groups"
$result += "Generated on: $timestamp"
$result += ("=" * 55)
$result += ""  # Blank line

foreach ($drive in $mappedDrives) {
    $driveLetter = $drive.Name
    $sharePath = $drive.DisplayRoot

    $result += "Drive Letter: $driveLetter"
    $result += "Path: $sharePath"
    $result += ("-" * 55)

    try {
        $acl = Get-Acl $sharePath
        $permissions = $acl.Access | Sort-Object AccessControlType, IdentityReference

        foreach ($perm in $permissions) {
            $result += "Identity: $($perm.IdentityReference)"
            $result += "Permissions: $($perm.FileSystemRights)"
            $result += "Access Type: $($perm.AccessControlType)"
            $result += ""  # Blank line for readability
        }
    } catch {
        $result += "Failed to retrieve permissions for $sharePath"
        $result += ""  # Blank line
    }

    $result += ""  # Separator between drives
}

# Save results
Set-Content -Path $outputFile -Value $result -Encoding UTF8

Write-Host "Export completed. File saved at: $outputFile"
Invoke-Item $outputFile