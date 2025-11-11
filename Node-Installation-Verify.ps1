# Verifica si Node.js está instalado
$node = Get-Command node -ErrorAction SilentlyContinue
if ($node) {
    Write-Host "✅ Node.js ya está instalado en este sistema."
} else {
    Write-Host "❌ Node.js no está instalado. Procediendo con la instalación..."

    # URL del instalador LTS de Node.js para Windows (x64)
    $url = "https://nodejs.org/dist/v18.17.1/node-v18.17.1-x64.msi"
    $output = "$env:TEMP\node-installer.msi"

    try {
        Invoke-WebRequest -Uri $url -OutFile $output
        Start-Process $output
        Write-Host "🚀 Instalador ejecutado. Sigue los pasos en pantalla para completar la instalación."
    } catch {
        Write-Host "⚠️ Error al descargar el instalador. Verifica tu conexión a internet o configuración de proxy."
    }
}
