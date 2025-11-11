import win32com.client

#ask for the body message
recipient = input("Enter the recipient please:")
subject = input("Enter the subject: ")
topic = input ("Enter the topic: ")

# Compose the message
body = f"Hi {recipient}, \n\nI'm reaching out in regards to {topic}. \n\nBest regards"

# Create and display the email in Outlook
outlook = win32com.client.Dispatch("Outlook.Application")
mail = outlook.CreateItem(0) # 0: olMailItem
mail.To = recipient
mail.Subject = subject
mail.Body = body
mail.Display() # Opens the email window