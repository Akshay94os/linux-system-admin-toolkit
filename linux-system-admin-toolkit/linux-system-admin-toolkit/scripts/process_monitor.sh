#!/bin/bash
echo "========== TOP PROCESSES =========="
ps aux --sort=-%cpu | head -11
echo
echo "========== MEMORY HEAVY PROCESSES =========="
ps aux --sort=-%mem | head -11
echo "============================================="
