#!/bin/bash

# Install auditd
sudo apt install -y auditd

# Enable service on boot
sudo systemctl enable auditd

# Start audit service
sudo systemctl start auditd

# Check status
sudo systemctl status auditd

echo "Audit logging enabled"
