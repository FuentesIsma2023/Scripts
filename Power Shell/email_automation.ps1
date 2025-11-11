# Definición de la función
function New-OutlookEmail {
    # Pedir el correo del destinatario y validar la entrada
    $RecipientEmail = Read-Host -Prompt "Introduce el correo electrónico del destinatario"
    while (-not ($RecipientEmail -match '^\S+@\S+\.\S+$')) {
        Write-Warning "Formato de correo electrónico no válido. Inténtalo de nuevo."
        $RecipientEmail = Read-Host -Prompt "Introduce el correo electrónico del destinatario"
    }

    # Pedir el nombre del destinatario
    $RecipientName = Read-Host -Prompt "Introduce el nombre del destinatario"

    # Cuerpo del correo utilizando una Heredoc (cuerda multi-línea)
    $EmailBody = @"
hi $RecipientName,

I hope this email finds you well.

This is just a test
"@

    # Asunto del correo
    $EmailSubject = "Test Email from PowerShell"

    # --- Creación del objeto Outlook ---

    try {
        # Intenta obtener una instancia de Outlook si ya está abierta
        $Outlook = [Runtime.InteropServices.Marshal]::GetActiveObject("Outlook.Application")
    }
    catch {
        # Si no está abierta, crea una nueva instancia de Outlook
        $Outlook = New-Object -ComObject Outlook.Application
    }
    
    # Crea un nuevo elemento de correo
    $MailItem = $Outlook.CreateItem(0) # 0 = olMailItem
    
    # --- Configuración del correo ---

    # Destinatario
    $MailItem.To = $RecipientEmail
    
    # Asunto
    $MailItem.Subject = $EmailSubject
    
    # Cuerpo (usa 1 para el formato de texto plano o 2 para HTML si quieres estilo)
    # Aquí usamos texto plano para la sencillez.
    $MailItem.Body = $EmailBody
    
    # Mostrar el correo para que el usuario pueda revisarlo y enviarlo
    $MailItem.Display()
    
}

# Ejecución de la función
New-OutlookEmail