#!/data/data/com.termux/files/usr/bin/bash
set -e

if [ ! -f "$HOME/.website_sync.sh" ] || [ ! -f "$HOME/.website_sync_config" ]; then
    echo "Error: Run ./setup_sync.sh first."
    exit 1
fi

if pgrep -f "\.website_sync\.sh" >/dev/null 2>&1; then
    echo "Sync is already running."
else
    nohup "$HOME/.website_sync.sh" > "$HOME/website_sync.log" 2>&1 &
    echo "Auto-sync started in the background (log: ~/website_sync.log)."
fi
