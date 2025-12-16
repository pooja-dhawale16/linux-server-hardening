#!/bin/bash

# Install Fail2Ban
yum install -y fail2ban

# Enable and start Fail2Ban
systemctl enable fail2ban
systemctl start fail2ban
