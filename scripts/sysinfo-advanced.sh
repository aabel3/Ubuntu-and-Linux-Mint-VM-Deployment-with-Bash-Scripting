#!/bin/bash
# sysinfo-advanced.sh
# Same menu as sysinfo-basic.sh, written with functions and a case statement.
# Everything shown is also appended to sysinfo-output.txt in the current directory.
# Must be run as root.
#
# Usage: sudo ./sysinfo-advanced.sh
#
# Written by: Avraham Abel

# Output file (screen and file)
output_file="sysinfo-output.txt"

# Check if the script is run with sudo
if [ "$EUID" -ne 0 ]; then
  echo "This script must be run as root. Please use sudo."
  exit 1
fi

# Prompts for a username and prints the UID
uid() {
  read -rp "Enter the username to find the UID: " username

  # Get the UID of the entered username by reading /etc/passwd
  user_id=$(grep "^$username:" /etc/passwd | cut -d':' -f3)

  # Check if the username exists and output the result
  if [ -n "$user_id" ]; then
    echo "The UID of user $username is: $user_id" | tee -a "$output_file"
  else
    echo "Error: User '$username' not found." | tee -a "$output_file"
    exit 2
  fi
}

# Prompts for a system service and checks its status
service() {
  read -rp "Enter the name of the system service to check: " service_name

  # Check the status of the specified system service and output the result
  systemctl status "$service_name" 2>&1 | tee -a "$output_file"
}

# Prompt the user to choose between UID or service status
while true; do
  echo "Please choose an option:"
  echo "A) Print the UID of a user"
  echo "B) Check the status of a system service"
  read -rp "Enter your choice (A/B): " choice

  case "$choice" in
    A|a)
      uid
      break
      ;;

    B|b)
      service
      break
      ;;

    *)
      echo "Invalid choice. Please enter only A or B." | tee -a "$output_file"
      ;;
  esac
done
