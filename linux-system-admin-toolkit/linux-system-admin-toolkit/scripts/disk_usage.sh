#!/bin/bash
echo "========== DISK USAGE =========="
df -h
echo
echo "Largest directories in current location:"
du -sh ./* 2>/dev/null | sort -hr | head -10
echo "================================"
