#!/bin/bash
echo "========== NETWORK INFORMATION =========="
echo
echo "Interfaces:"
ip -brief address 2>/dev/null || ifconfig 2>/dev/null
echo
echo "Routes:"
ip route 2>/dev/null
echo
echo "Listening Ports:"
ss -tuln 2>/dev/null
echo "========================================="
