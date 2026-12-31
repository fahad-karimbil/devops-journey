#!/bin/bash
set -eu
cd "$HOME/devops-journey"
mkdir -p backups
backup_name="backup-$(date +%F-%H%M%S).tar.gz"
tar --exclude='notes/secret.txt' -czf "backups/$backup_name" notes scripts projects README.md
echo "Backup created: backups/$backup_name"
ls -lh "backups/$backup_name"
