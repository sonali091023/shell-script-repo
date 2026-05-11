#!/bin/bash
<<info
This is an explanation f the function
info

function create_user {
	
	read -p "Enter username: " username
	
	sudo useradd -m $username
	
	echo “User created successfully”
}
create_user

