#!/bin/bash
# sysinfo-basic.sh
# Menu script: A) show the UID of a user, B) show the status of a service.
# Everything shown is also appended to sysinfo-output.txt in the current directory.
# Must be run as root.
#
# Usage: sudo ./sysinfo-basic.sh
#
# Written by: Avraham Abel

# Output file
fout="sysinfo-output.txt"

# Test for sudo
user=$(whoami)
if [ "$user" != "root" ]
then
	echo "You must run this script with root privileges. Please use sudo" | tee -a "$fout"
	exit 1
fi

# Options menu
# Ask the user for their choice
clear
echo "Please pick one of these options" | tee -a "$fout"
echo "Option A) Show the user ID of a user on the system" | tee -a "$fout"
echo "Option B) The status of a service" | tee -a "$fout"
read -rp "Your choice (A or B): " firstin
# Checks to make a valid choice (accepts upper and lower case)
firstin=$(echo "$firstin" | sed 's/A/a/g' | sed 's/B/b/g')
while [ "$firstin" != "a" ] && [ "$firstin" != "b" ]
do
	echo "That is not a valid selection" | tee -a "$fout"
	read -rp "Please pick A or B: " firstin
	firstin=$(echo "$firstin" | sed 's/A/a/g' | sed 's/B/b/g')
done

# Option A and B logic
# If option A is selected
if [ "$firstin" == "a" ]
then
	# Asks for the username of the user they want to check the UID for
	clear
	echo "You have selected option A" | tee -a "$fout"
	read -rp "Please select a user by typing in their username: " username
	# Checks to see if the username exists in the /etc/passwd file
	if grep -q "^$username:" /etc/passwd
	then
		# Grabs the UID of the username from the /etc/passwd file
		iduser=$(grep "^$username:" /etc/passwd | cut -d: -f3)
		clear
		echo "The UID of the user $username is $iduser" | tee -a "$fout"
	else
		echo "The user $username does not exist on this system." | tee -a "$fout"
		exit 2
	fi
# If option B is selected
else
	clear
	echo "You have selected option B" | tee -a "$fout"
	read -rp "Please enter the name of the service you would like to check the status of: " serstat
	systemctl status "$serstat" 2>&1 | tee -a "$fout"
fi
