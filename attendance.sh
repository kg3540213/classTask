#!/bin/bash

# Create directory if not exists
mkdir -p raw

# CSV file path
file="raw/data.csv"

# If file doesn't exist, add header
if [ ! -f "$file" ]; then
    echo "RollNo,Name,Status" > "$file"
fi

# Read multiple student records
while true
do
    read -p "Enter Roll Number: " roll
    read -p "Enter Name: " name
    read -p "Enter Status (Present/Absent): " status
    
    # Save data to file
    echo "$roll,$name,$status" >> "$file"
    
    read -p "Do you want to add another record? (y/n): " choice
    if [ "$choice" != "y" ]; then
        echo "Data saved to $file"
        break
    fi
done

