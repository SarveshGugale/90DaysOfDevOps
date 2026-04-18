#!/bin/bash

check_disk () {
     echo "disk usage"
     df -h
}

check_memory () {
     echo "check memory"
     free -h 
}


check_disk
check_memory