#check whether the script is running with adminstrator privileges

if [["$EUID -ne 0]]; then
    echo "please run the script using sudo"
    exit 1
fi

#creates a new user
create_user(){
    echo ""
    read -r -p "Enter the new username : "username
    if id "$username" &>/dev/null; then
            echo "User '$username' already exists" 
    else
          #create a user with home directory
          useradd -m -s /bin/bash "$username"

          if [[$? -eq 0]]; then
              echo "User '$username' createdd succesfully"
              passwd "$username"
          else
                echo "failed to create to user"
          fi
      fi
}


#creates a group
create_group()
{
   echo""
   read -r -p "Enter new group name:" groupname

   if getent group "$groupname" >/dev/null; then
          echo "Group '$groupname' already exists"
   else
        groupadd "$groupname"
        if [[$? -eq 0]]; then
            echo "group '$groupname' created successfully"
        else
             echo "failed to create group"
        fi
   fi
}

# add existing user to group
add_user_to_group()
{
  echo""
  read -r -p "Enter username :" username
  read -r -p "Enter group name : " groupname

  #check if user exists
  if ! id "$username" &>/dev/null; then
        echo "User '$username' does not exists"
        return
  fi

  if ! getent group "$groupname" >/dev/null; then
        echo "Group '$groupname' does not exists"
        return
  fi

#adding user to group
usermod -aG "$groupname" "$username"
if [[$? -eq 0]]; then
   echo "User '$username' added to group '$groupname'"
else
   echo " Failed to add user to group"
fi
}

# Function to display group information.
display_group() {
    echo ""
    read -r -p "Enter group name: " groupname

    if getent group "$groupname" >/dev/null; then
        echo ""
        echo "Group Information"
        echo "-----------------"
        getent group "$groupname"
    else
        echo "Group '$groupname' does not exist."
    fi
}

# Main menu.
while true
do
    echo ""
    echo "===================================="
    echo "   LINUX USER AND GROUP MANAGEMENT"
    echo "===================================="
    echo "1. Create User"
    echo "2. Create Group"
    echo "3. Add User to Group"
    echo "4. Display User Information"
    echo "5. Display Group Information"
    echo "6. Exit"
    echo "===================================="

    read -r -p "Enter your choice: " choice

    case "$choice" in
        1)
            create_user
            ;;
        2)
            create_group
            ;;
        3)
            add_user_to_group
            ;;
        4)
            display_user
            ;;
        5)
            display_group
            ;;
        6)
            echo "Exiting User Management Script."
            break
            ;;
        *)
            echo "Invalid choice. Please select 1 to 6."
            ;;
    esac
done






