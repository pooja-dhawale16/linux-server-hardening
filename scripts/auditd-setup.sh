#!/bin/bash

# Install Auditd
yum install -y audit

# Enable Auditd
systemctl enable auditd

# Add audit rules
cat <<EOF > /etc/audit/rules.d/audit.rules
-w /var/log/secure -p wa -k security_logs
-w /etc/passwd -p wa -k passwd_changes
-w /etc/shadow -p wa -k shadow_changes
-w /etc/group -p wa -k group_changes
EOF

# Load audit rules safely
augenrules --load
