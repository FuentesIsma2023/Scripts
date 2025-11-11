# Prompt the user to choose between 'greeting' or 'farewell'
$messageType = Read-Host "Please enter 'greeting' or 'farewell'"

# Create an Outlook COM object to interact with the Outlook application
$outlook = New-Object -ComObject Outlook.Application

# Create a new mail item (email draft)
$mail = $outlook.CreateItem(0)

# Set the message body based on the user's input
if ($messageType -eq "greeting") {
	$mail.Body = "Hello World"
} elseif ($messageType -eq "farewell") {
	$mail.Body = "Goodbye World"
} else {
	# Default message if input is invalid
	$mail.Body = "Wrong Option Chosen"
}

# Display the email draft in Outlook
$mail.Display()
