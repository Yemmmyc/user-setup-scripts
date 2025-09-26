User Setup Automation Scripts

Automating Linux user account creation can save time, reduce errors, and enforce consistency across environments.
This project provides a Bash script that automatically creates users from a text file, assigns random passwords, adds them to a group, and enforces a password reset on first login.

📌 Features

Reads usernames from a developers.txt file.

Creates a Linux group (developers) if it doesn’t exist.

Automatically generates secure random passwords.

Saves credentials to a user_passwords.txt file.

Enforces password change at first login for security.

Skips existing users gracefully (no duplication errors).

🛠️ Requirements

Linux system (tested on Ubuntu via WSL).

Root or sudo privileges.

Bash shell.

🚀 Usage

Clone this repository:

git clone https://github.com/yemisi76/user-setup-scripts.git
cd user-setup-scripts


Add your developers in developers.txt:

alice
bob
charlie
david


Run the setup script:

sudo ./auto_setup_users.sh


View the generated credentials:

cat user_passwords.txt

📂 Project Structure
user-setup-scripts/
│── auto_setup_users.sh   # Main script to create users
│── developers.txt        # List of usernames
│── user_passwords.txt    # Output file with generated credentials

📌 Main script: auto_setup_users.sh


🔒 Security Notes

The user_passwords.txt file contains plaintext passwords — delete or move it securely after distributing credentials.

Always enforce users to change their password at first login (already handled in the script).

Restrict permissions so only admins can read the credentials file.

✨ Example Run
=== Creating developers group if not exists ===
Group 'developers' created.
=== Processing user: alice ===
User alice created and added to 'developers' group.
=== Processing user: bob ===
User bob created and added to 'developers' group.
=== Setup complete ===
Credentials saved in user_passwords.txt

📖 License

This project is open-source under the MIT License.
