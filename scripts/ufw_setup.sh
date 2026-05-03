#!/bin/bash

# Update system
sudo apt update

# Install UFW
sudo apt install -y ufw

# Allow SSH
sudo ufw allow OpenSSH

# Enable firewall
sudo ufw --force enable

# Show status
sudo ufw status

echo "UFW firewall configured"
