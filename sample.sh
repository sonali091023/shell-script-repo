#!/bin/bash

<<comment
name="Sonali"
if [ "$name" != "Sonali" ]; then
echo "Match"
else
echo "not match"
fi
comment

echo "=========User creation steps================="

#read -p "enter username" $1

#read -p "enter password" $2

function user_creation {

	sudo useradd -m "$1"

	echo "User created successfully $1"
}

function set_pswd {

	echo -e "$2\n$2" | sudo passwd "$1"

	echo "for user $1 password set successfully"

}

function delete_created_user {
	
	echo "========delete the created user now======="

	sudo userdel -r "$1" 2>/dev/null

	echo "Created user $1 deleted successfully"

}

function verify_user_existance {

	if [ $(cat /etc/passwd | grep "$1" | wc | awk '{print $1}') == 0 ]; then 

		echo "As wc is 0 the user is deleted"
	else
		echo "User exists"
	fi
}

user_creation $1 
set_pswd $1 $2
delete_created_user $1
verify_user_existance $1
