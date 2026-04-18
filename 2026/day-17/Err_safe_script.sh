#!/bin/bash

set -e
echo "Starting safe script..."

# Create directory
mkdir -p /tmp/devops-test || { echo "Failed to create directory"; exit 1; }

# Navigate into directory
cd /tmp/devops-test || { echo "Failed to navigate"; exit 1; }

# Create a file
touch test.txt  || { echo "Failed to create file"; exit 1; }

echo "File created successfully inside /tmp/devops-test"


