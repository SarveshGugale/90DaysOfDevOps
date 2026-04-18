#!/bin/bash

set -euo pipefail

host_name() {
    echo "Hostname:"
    hostname

    echo "OS Info:"
    uname -a
}

check_uptime() {
    echo "Uptime:"
    uptime
}

check_disk() {
    echo "Disk Usage:"
    df -h | head -n 5
}

check_memory() {
    echo "Memory Usage:"
    top -l 1 | grep PhysMem
}

top_processes() {
    echo "Top 5 CPU Processes:"
    ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head -n 6
}

main() {
    echo "System Monitoring Script"
    echo "============================"

    host_name
    check_uptime
    check_memory
    check_disk
    top_processes
}

main