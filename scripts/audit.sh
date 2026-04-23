#!/bin/bash

echo "--- STARTING SYSTEM AUDIT ---" > reports/latest_audit.txt
date >> reports/latest_audit.txt

echo -e "\n[1] SYSTEM UPTIME:" >> reports/latest_audit.txt
uptime >> reports/latest_audit.txt

echo -e "\n[2] NETWORK INTERFACES (IPs):" >> reports/latest_audit.txt
ip addr | grep "inet " >> reports/latest_audit.txt

echo -e "\n[3] INTERNET CONNECTIVITY CHECK (Google):" >> reports/latest_audit.txt
curl -I https://google.com 2>&1 | head -n 1 >> reports/latest_audit.txt

echo -e "\n[4] SECURITY: RECENT LOGIN ATTEMPTS:" >> reports/latest_audit.txt
last -n 5 >> reports/latest_audit.txt

echo "--- AUDIT COMPLETE ---"
