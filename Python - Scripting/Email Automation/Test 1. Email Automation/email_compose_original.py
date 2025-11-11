# email_generator.py
# This script helps generate MFA or Follow-up emails based on user input.
# Author: Ismael Najera

def generate_mfa_email(invitation_link, recipient_email, recipient_name):
    subject = "Zoom Session to Set Up Okta Verify (MFA)"
    body = f"""Dear {recipient_name},

Please click the link below to join a Zoom session where I’ll help you enroll your phone in Okta Verify for Multi-Factor Authentication (MFA).

🔗 Zoom Link: {invitation_link}

Make sure to have your phone and a valid photo ID ready for identity verification.

Let me know if you have any issues joining.

Best,
"""
    return recipient_email, subject, body

def generate_followup_email(recipient_email, recipient_name, ticket_number, issue):
    subject = f"Follow up on the ticket {ticket_number}"
    body = f"""Hello {recipient_name},

I hope this email finds you well.

I'm reaching out to follow up on the issue with {issue}.

Can you please let me know if you are still needing any assistance in the matter or if your issue has been resolved, maybe someone else has already assisted?

Looking forward to your response.

Kind regards,
Ismael Najera
Jr. Technical Support Analyst
"""
    return recipient_email, subject, body

def main():
    print("What type of email would you like to send?")
    print("1. MFA")
    print("2. Follow-up")
    choice = input("Enter the number of your choice: ")

    if choice == "1":
        invitation_link = input("Enter the Zoom invitation link: ")
        recipient_email = input("Enter the recipient's email: ")
        recipient_name = input("Enter the recipient's name: ")
        recipient_email, subject, body = generate_mfa_email(invitation_link, recipient_email, recipient_name)
    elif choice == "2":
        recipient_email = input("Enter the recipient's email: ")
        recipient_name = input("Enter the recipient's name: ")
        ticket_number = input("Enter the ticket number: ")
        issue = input("Enter the issue: ")
        recipient_email, subject, body = generate_followup_email(recipient_email, recipient_name, ticket_number, issue)
    else:
        print("Invalid choice. Please select 1 or 2.")
        return

    print("\n--- Email Preview ---")
    print(f"To: {recipient_email}")
    print(f"Subject: {subject}")
    print("Body:")
    print(body)

if __name__ == "__main__":
    main()
