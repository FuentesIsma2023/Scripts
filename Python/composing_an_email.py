import os

# Define destinatario, asunto y cuerpo del correo
recipient = input("Enter the recipient please:")
subject = input("Enter the subject please: ")
body = input("Enter the content of the email: ")

# AppleScript to create a new message
apple_script = f'''
tell application "Microsoft Outlook"
    set newMessage to make new outgoing message with properties {{subject:"{subject}", content:"{body}"}}
    tell newMessage
        make new recipient with properties {{email address:{{address:"{recipient}"}}}}
    end tell
    open newMessage
end tell
'''

# Ejecutar el AppleScript desde Python
os.system(f"osascript -e '{apple_script}'")
