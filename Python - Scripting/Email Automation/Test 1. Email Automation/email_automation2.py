import subprocess

def open_outlook_email(recipient_email, subject, body):
    powershell_comman = f'''
    $outlook = New-Object -ComObject Outlook.Application
    $Mail = $Outlook.CreateItem(0)
    $Mail.To = "{recipient_email}"
    $Mail.Subject = "{subject}"
    $Mail.Body = @"
{body}
"@
    $Mail.Display()
    '''
    