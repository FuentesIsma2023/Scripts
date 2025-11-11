# Stored credentials
$credList = cmdkey /list

# Filter
$networkCreds = $credList | Where-Object { $_ -match "Target: Domain:target=" -or $_ -match "\\\\" }

# Show
$networkCreds
