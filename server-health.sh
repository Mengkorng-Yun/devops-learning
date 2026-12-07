
#!/bin/bash

# ==========================================
# Server Health Check
# DevOps Learning - Day 2
# ==========================================

set -o pipefail

LOG_FILE="./health-check.log"

# Logging function
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

# Check operating system
OS=$(uname -s)

log "===================================="
log "SERVER HEALTH CHECK STARTED"
log "Hostname: $(hostname)"
log "Operating System: $OS"
log "===================================="

# 1. Check system uptime
log "[1] SYSTEM UPTIME"
uptime

# 2. Check disk usage
log "[2] DISK USAGE"
df -h /

# 3. Check memory usage
log "[3] MEMORY USAGE"

if [[ "$OS" == "Linux" ]]; then
    free -h
else
    echo "Linux memory command unavailable."
    echo "This section requires a Linux server."
fi

# 4. Check CPU load
log "[4] CPU LOAD"
uptime

# 5. Check critical service
log "[5] SERVICE STATUS"

if [[ "$OS" == "Linux" ]] && command -v systemctl >/dev/null 2>&1; then
    if systemctl is-active --quiet ssh; then
        log "SSH SERVICE: RUNNING"
    else
        log "SSH SERVICE: NOT RUNNING"
    fi
else
    log "Service check skipped: Linux systemd is required."
fi

log "===================================="
log "SERVER HEALTH CHECK COMPLETED"
log "===================================="

