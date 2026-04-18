#!/bin/bash

packages=("nginx" "curl" "wget")

echo "Checking packages..."

sudo apt-get update -y

for pkg in "${packages[@]}"
do
  echo "-----------------------------"
  echo "Checking: $pkg"

  if dpkg -s "$pkg" >/dev/null 2>&1; then
    echo "$pkg already installd"
  else
    echo "$pkg not installed"
    echo "Installing $pkg..."
    sudo apt-get install -y "$pkg"
  fi
done

echo "-----------------------------"
echo "All done"