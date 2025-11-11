# Crear una instancia de la aplicación de Word
$word = New-Object -ComObject Word.Application

# Crear un nuevo documento
$doc = $word.Documents.Add()

# Obtener la fecha actual en el formato deseado
$date = Get-Date -Format "yyyy-MM-dd"

# Definir el nombre del archivo
$filename = "Actividades del dia de hoy $date.docx"

# Agregard contenido al documento
$selection = $word.selection
$selection.TypeText("Caller Name:")
$selection.TypeParagraph()
$selection.TypeText("Issue:")
$selection.TypeParagraph()
$selection.TypeText("Hardware or Software")
$selection.TypeParagraph()
$selection.TypeText("Hypothesis:")
$selection.TypeParagraph()
$selection.TypeText("Work Around:")
$selection.TypeParagraph()
$selection.TypeText("Ticket?")
$selection.TypeParagraph()

# Guardar el documento en el escritorio
$doc.SaveAs([System.IO.Path]::Combine($env:USERPROFILE, "Daily Activities", $filename))

# Hacer visible la aplicación de Word
$word.Visible = $true
