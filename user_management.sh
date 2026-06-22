#!/bin/bash
while true
do
  echo "1. Create User"
  echo "2. Delete User"
  echo "3. create group"
  echo "4. Add User To Group"
  echo "5. Backup Directory"
  echo "6. Exit" 

  read -p "Choose an option: " choice
  case $choice in
  1)
   read -p  "Enter username: " username
   sudo useradd $username
   echo "User $username created successfully"
   echo "$(date) - user $username created succesfully" >> activity.log
   ;;
  2)
   read -p "Enter username to delete: " username
   sudo userdel $username
   echo "User $username deleted successfully"
   echo "$(date) - User $username deleted successfully" >>activity.log
   
   ;;
  3)
  read -p "Enter group name: " groupname
  sudo groupadd $groupname
  echo "Group $groupname created successfully"
  echo "$(date) - Group $groupname created" >> activity.log
  ;;

  4)
   read -p "Enter username: " username
   read -p "Enter groupname: " groupname
   sudo usermod -aG $groupname $username
   echo "User $username added to group $groupname"
   echo "$(date) - user $username added to group $groupname" >>activity.log
   ;;
   5)
   read -p "Enter the path: " dir
   if [ -d "$dir" ]
   then

       tar -czf backups/backup_$(date +%F_%H-%M-%S).tar.gz "$dir"
       echo "backup created successfully"
       echo "$(date) - Backup created for $dir" >> activity.log
    else
        echo "Directory does not exist"
    fi
   ;;
   6)
   echo "Exit Selected"
   break
   ;;
   *)
  echo "Invalid Option"
    ;;
  esac
done 

  