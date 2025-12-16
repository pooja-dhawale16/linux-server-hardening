#!/bin/bash

# Enable and start firewalld
systemctl enable firewalld
systemctl start firewalld

# Allow SSH
firewall-cmd --permanent --add-service=ssh

# Reload firewall rules
firewall-cmd --reload
