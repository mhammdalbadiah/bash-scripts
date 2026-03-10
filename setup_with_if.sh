#!/bin/bash


echo "Please Enter File name : "
read name 


if [ -e  "$name" ]; then 

echo "Sorry , This file is already there ! " 
exit 1 

fi 


mkdir "$name"
cd "$name"
touch README.md
mkdir src tests docs


echo " Project Structer Created successfuly ! " 

