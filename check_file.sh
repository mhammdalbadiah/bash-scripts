#!/bin/bash





echo "Please Enter file name : " 
read name 


if [ -f "$name" ]; then 

 echo "Sorry , this file is already exists "  
 exit 1 

fi 


touch "$name"

echo "file has been created succssefuly ! "


