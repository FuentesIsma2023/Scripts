# SCRIPT BEGINS HERE

# Line 1: Clear the console and set the script's title.
Clear-Host
$host.ui.RawUI.WindowTitle = "Outlook Email Automation Script"

# Line 2-7: Define a function to display the menu.
Function Show-Menu {
    Write-Host "Please select the type of email you want to send:"
    Write-Host "----------------------------------------------------"
    Write-Host "1. Follow-up"
    Write-Host "2. Okta Enrollment"
    Write-Host "3. First Interaction (New Ticket)"
    Write-Host "4. Ticket Closure (No Response)"
}

# Line 8: Call the function to display the menu.
Show-Menu

# Line 9-10: Get user input for their choice.
$choice = Read-Host "Enter your choice (1-4)"

# Line 11-12: Get common variables like the customer's name and ticket number.
$customerName = Read-Host "Enter the customer's name"
$ticketNumber = Read-Host "Enter the ticket number"

# Line 13-14: Initialize variables for email subject and body.
$subject = ""
$body = ""

# Line 15-37: Use a Switch statement to set the subject and body based on the user's choice.
switch ($choice) {
    "1" {
        $subject = "Follow-up regarding Ticket: $ticketNumber"
        $body = @"
Dear $customerName,

This is a follow-up regarding your ticket $ticketNumber. We are checking to see if the issue has been resolved.

If you have any further questions, please reply to this email.

Thank you,
Your Name
"@
    }
    "2" {
        $subject = "Okta Enrollment for Ticket: $ticketNumber"
        $body = @"
Dear $customerName,

This is to assist you with your Okta enrollment. Please click on the link below and follow the instructions to set up your account.

Okta Enrollment Link: [Insert Okta Link Here]

If you encounter any issues, please let us know.

Thank you,
Your Name
"@
    }
    "3" {
        $subject = "This email is to assist you with your ticket: $ticketNumber"
        $body = @"
Dear $customerName,

We have received your ticket $ticketNumber and are working on your request.

We will provide an update as soon as possible.

Thank you,
Your Name
"@
    }
    "4" {
        $subject = "Ticket Closure: $ticketNumber (lack of response)"
        $body = @"
Dear $customerName,

This email is to inform you that your ticket $ticketNumber will be closed due to a lack of response.

If you still require assistance, please feel free to open a new ticket or reply to this email within 24 hours.

Thank you,
Your Name
"@
    }
    default {
        Write-Host "Invalid choice. Exiting script." -ForegroundColor Red
        Exit
    }
}

# Line 38-39: Use a check to ensure we got valid information.
if (-not $subject) {
    Write-Host "Could not create email. Exiting." -ForegroundColor Red
    Exit
}

# Line 40-42: Create an Outlook object and a new email item.
$outlook = New-Object -ComObject Outlook.Application
$mail = $outlook.CreateItem(0)

# Line 43-46: Populate the email properties with the variables we created.
# You can add a recipient here if you know it, e.g., $mail.To = "someone@example.com"
$mail.Subject = $subject
$mail.Body = $body
# Line 47: Display the email for the user to review before sending.
$mail.Display()

# SCRIPT ENDS HERE