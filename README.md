# Zsh Automation Scripts

Source code for **Zsh Shell Tutorial Lesson 27: Automation Scripts**.

Write practical automation scripts for backup, system maintenance, and deployment workflows.

## Scripts

| Script | Description |
|---|---|
| `setup_demo.sh` | Creates the demo environment (project files, logs, backups, deploy target) |
| `auto_backup.sh` | Backup automation with tar archives, verification, and retention |
| `auto_maintenance.sh` | System maintenance: log rotation, disk usage, health checks, cleanup |
| `auto_deploy.sh` | Deploy workflow: dependency check, build, rollback safety, rsync deploy |

## Usage

```zsh
# Set up the demo environment first
chmod +x *.sh
./setup_demo.sh

# Run each script
./auto_backup.sh
./auto_maintenance.sh
./auto_deploy.sh
```

## Topics Covered

- `tar -czf` — Create compressed archives with date stamps
- `tar -tzf` — Verify archive contents
- `find -mtime +7 -delete` — Automatic backup retention policy
- Log rotation — Rename in reverse order to prevent overwrites
- `gzip` — Compress old log files
- `du -sh` — Disk usage reports
- `command -v` — Check if tools are installed
- `find -name "*.tmp" -mtime +3 -delete` — Clean up stale temp files
- Dependency checking — Verify required tools before deploying
- `rsync -av` — Efficient file sync for deployment
- Rollback safety — Save previous version before deploying
- Color helpers — `success()`, `error()`, `warn()`, `info()` for readable output

## Series

Part of the **Zsh Shell Tutorial** series by CelesteAI.
