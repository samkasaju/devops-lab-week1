#!/bin/bash
USERNAME="devopsuser"

sudo mkdir -p $USER_HOME/.ssh
sudo cp /home/vagrant/.ssh/authorized_keys $USER_HOME/.ssh/authorized_keys
sudo chmod 700 $USER_HOME/.ssh
sudo chmod 600 $USER_HOME/.ssh/authorized_keys
sudo chown -R $USERNAME:$USERNAME $USER_HOME/.ssh

echo "SSH setup completed for $USERNAME"
