#!/bin/bash

echo "Please enter the file name : " 
read name 

mkdir $name 
cd $name 

touch README.md 
mkdir src 
mkdir docs 
mkdir tests 



