#!/bin/zsh
# System Maintenance — log rotation, disk check, cleanup

# Color helpers
success() { echo "\e[32m✓ $1\e[0m"; }
info()    { echo "\e[34mℹ $1\e[0m"; }
warn()    { echo "\e[33m⚠ $1\e[0m"; }

LOG_DIR="/tmp/auto_demo/logs"

echo "=== Maintenance Script ==="
echo ""

# --- Log Rotation ---
echo "--- Log Rotation ---"
for i in 3 2 1; do
  [[ -f "$LOG_DIR/app.log.$i" ]] && mv "$LOG_DIR/app.log.$i" "$LOG_DIR/app.log.$((i+1))"
done
[[ -f "$LOG_DIR/app.log" ]] && mv "$LOG_DIR/app.log" "$LOG_DIR/app.log.1"
touch "$LOG_DIR/app.log"
success "Rotated logs (app.log  app.log.1  ...)"

# Compress old logs
gzip -f "$LOG_DIR"/app.log.[3-9] 2>/dev/null
success "Compressed old log files"
ls -lh "$LOG_DIR"/
echo ""

# --- Disk Usage Report ---
echo "--- Disk Usage ---"
du -sh /tmp/auto_demo/*/ 2>/dev/null
echo ""

# --- Health Check: verify required tools ---
echo "--- Health Check ---"
TOOLS=(zsh git tar rsync gzip)
for tool in "${TOOLS[@]}"; do
  if command -v "$tool" > /dev/null; then
    success "$tool is installed"
  else
    warn "$tool is MISSING"
  fi
done
echo ""

# --- Cleanup old temp files ---
echo "--- Cleanup ---"
old_tmp=$(find /tmp/auto_demo -name "*.tmp" -mtime +3 | wc -l | tr -d ' ')
find /tmp/auto_demo -name "*.tmp" -mtime +3 -delete
success "Removed $old_tmp temp file(s) older than 3 days"

