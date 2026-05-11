#!/bin/bash

echo "Install the package: $1"

sudo apt update

sudo apt install $1 -y

echo "$1 app installed successfully"

echo "Check the installed package service"

sudo systemctl status $2

echo "$2 app is active"
