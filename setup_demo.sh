#!/bin/zsh
# Setup demo environment for Lesson 27: Automation Scripts
# This script creates ALL demo artifacts — demo scripts never create files

set -e

echo "Setting up Lesson 27 demo environment..."

# --- Clean up previous runs ---
rm -rf /tmp/auto_demo
echo "  Cleaned up previous demo data"

# --- 1. Fake project directory ---
mkdir -p /tmp/auto_demo/myproject/src
cat > /tmp/auto_demo/myproject/src/app.py << 'PY'
#!/usr/bin/env python3
"""Main application entry point."""

def main():
    print("Hello from MyProject v1.0")

if __name__ == "__main__":
    main()
PY

cat > /tmp/auto_demo/myproject/README.md << 'MD'
# MyProject
A sample project for automation demos.
MD

cat > /tmp/auto_demo/myproject/config.yml << 'YML'
app:
  name: myproject
  version: "1.0.0"
  debug: false
YML

echo "  Project created at /tmp/auto_demo/myproject/"

# --- 2. Dotfiles directory ---
mkdir -p /tmp/auto_demo/dotfiles

cat > /tmp/auto_demo/dotfiles/.zshrc_custom << 'ZSH'
# Custom Zsh config
export EDITOR=nvim
alias ll='ls -la'
ZSH

cat > /tmp/auto_demo/dotfiles/.gitconfig_custom << 'GIT'
[user]
    name = Demo User
    email = demo@example.com
[core]
    editor = nvim
GIT

echo "  Dotfiles created at /tmp/auto_demo/dotfiles/"

# --- 3. Log files ---
mkdir -p /tmp/auto_demo/logs
echo "[$(date)] INFO: App started successfully" > /tmp/auto_demo/logs/app.log
for i in 1 2 3; do
    echo "[2025-01-0${i}] INFO: Old log entry ${i}" > /tmp/auto_demo/logs/app.log.${i}
done
echo "  Log files created at /tmp/auto_demo/logs/"

# --- 4. Backups dir with old archives ---
mkdir -p /tmp/auto_demo/backups
# Create a few old backup files (dated 10+ days ago)
touch /tmp/auto_demo/backups/myproject_2025-01-01_0800.tar.gz
touch /tmp/auto_demo/backups/dotfiles_2025-01-01_0800.tar.gz
touch -t 202501010800 /tmp/auto_demo/backups/myproject_2025-01-01_0800.tar.gz
touch -t 202501010800 /tmp/auto_demo/backups/dotfiles_2025-01-01_0800.tar.gz
echo "  Old backups created at /tmp/auto_demo/backups/"

# --- 5. Deploy target directory ---
mkdir -p /tmp/auto_demo/deploy_target
echo "  Deploy target at /tmp/auto_demo/deploy_target/"

# --- 6. Temp files for cleanup demo ---
touch -t 202501010800 /tmp/auto_demo/myproject/build_cache.tmp
touch -t 202501010800 /tmp/auto_demo/myproject/session.tmp
echo "  Temp files created for cleanup demo"

echo ""
echo "Demo environment ready!"
