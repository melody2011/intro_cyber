#!/bin/bash

# This script creates multiple users based on an array of usernames.
#
# Username array
usernames=("atanaka" "alee" "rpatel")

# Check that the script is being run with administrator permissions
if [ "$EUID" -ne 0 ]; then 
echo "Please run this script using sudo" 
exit 1 
fi 

# Create the users and theirhome directories 
for username in "${usernames[@]}"
do
echo "Preparing user: $username" 

# If the user already exists, delete the account 
if id "$username" &>/dev/null; then
userdel "$username" 
fi

# Delete everything in the existing home directory
if [ -d "/home/$username" ]; then
rm -rf "/home/$username"
fi 

# Create the user with the home directory 
useradd -m "$username" 

echo "Created user $username" 
done

# Create homework and projects direcories for each user 
for username in "${usernames[@]}"
do 
mkdir -p "/home/$username/homework" 
mkdir -p "/home/$username/projects" 

echo "Created homework and projects directories for $username" 
done

# Create homework1 in User 1's homework directory 
echo "My Answers" > /home/atanaka/homework/homework1

echo "Created homework1 for User 1" 

# Create a hard link for User 2 
ln /home/atanaka/homework/homework1 /home/alee/homework/homework1

echo "Created hard link for User 2" 

# Create a symbolic link for User 3 
ln -s /home/atanaka/homework/homework1 /home/rpatel/homework/homework1

echo "Created symbolic link for User 3" 

# Print the contents of homework1 for each user 
echo "User 1 homework1 contents:"
cat /home/atanaka/homework/homework1

echo "User 2 homework1 contents:"
cat /home/alee/homework/homework1

echo "User 3 homework1 contents:"
cat /home/rpatel/homework/homework1

echo "Project completed sccessfully" 