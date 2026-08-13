#!/bin/bash

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"

while true; do
    echo
    echo "======================================"
    echo "       Linux Admin Toolkit"
    echo "======================================"
    echo "1. System Information"
    echo "2. Disk Usage"
    echo "3. Memory Usage"
    echo "4. Process Monitor"
    echo "5. Network Information"
    echo "6. Backup"
    echo "7. Exit"
    echo "======================================"
    read -rp "Enter your choice: " choice

    case "$choice" in
        1) bash "$BASE_DIR/scripts/system_info.sh" ;;
        2) bash "$BASE_DIR/scripts/disk_usage.sh" ;;
        3) bash "$BASE_DIR/scripts/memory_usage.sh" ;;
        4) bash "$BASE_DIR/scripts/process_monitor.sh" ;;
        5) bash "$BASE_DIR/scripts/network_info.sh" ;;
        6) bash "$BASE_DIR/scripts/backup.sh" ;;
        7) echo "Goodbye!"; exit 0 ;;
        *) echo "Invalid choice." ;;
    esac

    echo
    read -rp "Press Enter to continue..."
done
