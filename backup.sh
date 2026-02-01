#!/bin/bash
# Backup Toolkit - Automated workspace backup

BACKUP_DIR="${HOME}/backups"
SOURCE_DIR="${1:-${HOME}/clawd}"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="${BACKUP_DIR}/clawd_backup_${TIMESTAMP}.tar.gz"

mkdir -p "$BACKUP_DIR"

echo "Creating backup of ${SOURCE_DIR}..."
tar -czf "$BACKUP_FILE" -C "$(dirname $SOURCE_DIR)" "$(basename $SOURCE_DIR)" \
  --exclude='node_modules' \
  --exclude='.git' \
  --exclude='*.safetensors' \
  --exclude='.tmp'

echo "Backup created: ${BACKUP_FILE}"
ls -lh "$BACKUP_FILE"
