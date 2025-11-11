# List of instances that might be causing lock outs

$machines = @(
	"LDCDTSANA01",
	"LDCDTSANA08",
	"LDCDTSANA05",
	"EULON-47L6D64"
)

for each ($machines in $machines) {
	Write-Host "Eliminating credentials saved for: $machine"
	cmdkey /delete:$machine
)
