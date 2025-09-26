#!/bin/bash

DEV_FILE="developers.txt"
PASS_FILE="user_passwords.txt"

echo "=== Creating developers group if not exists ==="
if ! getent group developers > /dev/null; then
    groupadd developers
    echo "Group 'developers' created."
else
    echo "Group 'developers' already exists."
fi

# Clear or create password file
> "$PASS_FILE"

# Loop through each name in developers.txt
while IFS= read -r username; do
    if id "$username" &>/dev/null; then
        echo "User $username already exists. Skipping."
    else
        echo "=== Processing user: $username ==="

        # Generate a random 12-char password
        password=$(openssl rand -base64 12)

        # Create user with home dir and bash shell, add to developers group
        useradd -m -s /bin/bash -G developers "$username"

        # Set password
        echo "$username:$password" | chpasswd

        # Force password change on first login
        passwd -e "$username"

        # Save credentials
        echo "$username : $password" >> "$PASS_FILE"

        echo "User $username created and added to 'developers' group."
    fi
done < "$DEV_FILE"

echo "=== Setup complete ==="
echo "Credentials saved in $PASS_FILE"
