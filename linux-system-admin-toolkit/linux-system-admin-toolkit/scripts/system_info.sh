#!/bin/bash
echo "========== SYSTEM INFORMATION =========="
echo "Hostname : $(hostname)"
echo "OS       : $(grep '^PRETTY_NAME=' /etc/os-release | cut -d= -f2- | tr -d '"')"
echo "Kernel   : $(uname -r)"
echo "Architecture : $(uname -m)"
echo "Uptime   : $(uptime -p)"
echo "Date     : $(date)"
echo "========================================"
