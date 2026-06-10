#!/bin/bash

source_dir=$1
backup_dir=$2

# Generate a timestamp for the backup file (format: YYYY-MM-DD-HH-MM-SS)
timestamp=$(date '+%Y-%m-%d-%H-%M-%S')

if [ -d "$source_dir" ];then
    echo "Error: Source directory does not exist"
fi

# Function to display usage instructions
display_usage (){
    echo "Usage: ./backup.sh <source dir> <backup dir>"
}

# Display usage and exit if no arguments are provided
if [ $# -eq 0 ]; then
    display_usage
    exit 1
fi

backup () {
    
    tar -czf "${backups_dir}/backup_${timestamp}.tar.gz" "${source_dir}" > /dev/null
    
    #check if tar command succeeded
    if [ $? -eq 0 ]; then
        echo "backup created sucessfully: backup_${timestamp}"
    else
        echo "Backup failed"
    exit 1
}

# Call the backup function
backup

delete_old_backups (){
    # old backups deleted
    echo "Deleting old backups:"

    # Find and remove .tar.gz files older than 14 days in the backup directory
    find "$backup_dir" -type f -name "*.gz" -mtime +14 -exec rm -f {} +
}

# Call the delete_old_backups
delete_old_backups



