#!/bin/zsh
# Backup Automation — tar, verify, retention

# Color helpers
success() { echo "\e[32m✓ $1\e[0m"; }
warn()    { echo "\e[33m⚠ $1\e[0m"; }

# Timestamp for this backup run
DATE=$(date +%Y-%m-%d_%H%M)
BACKUP_DIR="/tmp/auto_demo/backups"

# Directories to back up
SOURCE_DIRS=(
  /tmp/auto_demo/myproject
  /tmp/auto_demo/dotfiles
)

echo "=== Backup Script ==="
echo "Date: $DATE"
echo ""

# Create archives for each source
for dir in "${SOURCE_DIRS[@]}"; do
  name=$(basename "$dir")
  archive="$BACKUP_DIR/${name}_${DATE}.tar.gz"
  tar -czf "$archive" -C "$(dirname "$dir")" "$name"
  size=$(du -h "$archive" | cut -f1)
  success "Backed up $name ($size)"
done

echo ""
echo "--- Verify latest backup ---"
tar -tzf "$BACKUP_DIR/myproject_${DATE}.tar.gz" | head -5
echo "..."

echo ""
echo "--- Retention: remove backups older than 7 days ---"
old=$(find "$BACKUP_DIR" -name "*.tar.gz" -mtime +7 | wc -l | tr -d ' ')
find "$BACKUP_DIR" -name "*.tar.gz" -mtime +7 -delete
warn "Removed $old old backup(s)"

echo ""
success "Backup complete! $(ls "$BACKUP_DIR"/*.tar.gz | wc -l | tr -d ' ') archive(s) in $BACKUP_DIR"

