#!/bin/bash

name=$1

echo "This is my Bash script!"
echo "Hello, $name!"
echo "Today is $(date)."

#Add To GitHub
git init
git add .
git commit -m "initial commit"

