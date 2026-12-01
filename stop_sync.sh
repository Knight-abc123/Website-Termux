#!/data/data/com.termux/files/usr/bin/bash

echo "Stopping GitHub auto-sync..."
pkill -f "\.website_sync\.sh" 2>/dev/null || true
echo "Sync stopped."