# Prompt the user to choose between 'greeting' or 'farewell'
$messageType = Read-Host "Please enter 'greeting' or 'farewell'"

# Create an Outlook COM object to interact with the Outlook application
$outlook = New-Object -ComObject Outlook.Application