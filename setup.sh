#!/bin/bash

# This script creates multiple users based on an array of usernames.
#
# Username array
usernames=("atanaka" "alee" "rpatel")

# create the users by looping through the array
for username in "${usernames[@]}"
do
    sudo rm -rf "/home/$username"
    sudo userdel "$username"
    sudo useradd -m "$username"
done
mkdir /home/atanaka
mkdir /home/alee
mkdir /home/rpatel
mkdir /home/atanaka/homework
# Creates the homework directory in the username atanaka
mkdir /home/alee/homework
mkdir /home/rpatel/homework
mkdir /home/atanaka/projects
mkdir /home/alee/projects
mkdir /home/rpatel/projects
echo "Successfully created users"
touch /home/atanaka/homework/homework1
# Creates the file homework1
echo 'My Answers' > /home/atanaka/homework/homework1
# Prints "My answers" onto the page under the homeowork1 file
sudo ln /home/atanaka/homework/homework1 /home/alee/homework/homework1
# Creates a hard link from "homework1" into alee's homework directory to "homework1" in atanaka's "homework" directory.
sudo ln -s /home/atanaka/homework/homework1 /home/rpatel/homework/homework1
# Creates a symbolic link from "homework" in rpatel's "homework" directory to "homework" in atanaka's "homework" directory
cat /home/atanaka/homework/homework1