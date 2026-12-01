#!/bin/bash

# This script creates multiple users based on an array of usernames.
#
# Username array
usernames=("atanaka" "alee" "rpatel")

# create the users by looping through the array
for username in "${usernames[@]}"
do
    sudo rm -rf "/home/$username"

done

sudo rm -rf /home/atanaka
sudo rm -rf /home/alee
sudo rm -rf /home/rpatel
sudo userdel atanaka
sudo userdel alee
sudo userdel rpatel
sudo useradd -m atanaka
sudo useradd -m alee
sudo useradd rpatel 

echo "Successfully created users"

mkdir /home/rpatel/project/homework
mkdir /home/alee/project/homework
mkdir /home/atanaka/project/homework

touch /home/"${usernames[@]}"/homework1
