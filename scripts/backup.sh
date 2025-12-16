#!/bin/bash

mkdir -p /opt/backups

tar -czf /opt/backups/etc-backup-$(date +%F).tar.gz /etc
tar -czf /opt/backups/home-backup-$(date +%F).tar.gz /home
