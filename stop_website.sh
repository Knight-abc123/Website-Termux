#!/data/data/com.termux/files/usr/bin/bash

echo "Stopping Nginx..."
nginx -s stop 2>/dev/null || killall nginx 2>/dev/null || true
echo "Website stopped."