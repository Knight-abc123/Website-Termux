#!/data/data/com.termux/files/usr/bin/bash

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SITE_DIR="$HOME/website"
[ -f "$HOME/.website_config" ] && source "$HOME/.website_config"

echo "Stopping services..."
nginx -s stop 2>/dev/null || killall nginx 2>/dev/null || true
pkill -f "\.website_sync\.sh" 2>/dev/null || true

echo "Removing website files and Nginx config..."
rm -rf "$SITE_DIR"
rm -f "$HOME/.website_config"

if [ -f "$PREFIX/etc/nginx/nginx.conf.bak" ]; then
    echo "Restoring original nginx.conf..."
    mv "$PREFIX/etc/nginx/nginx.conf.bak" "$PREFIX/etc/nginx/nginx.conf"
fi

echo ""
read -p "Do you also want to remove the sync scripts (setup_sync.sh, start_sync.sh, stop_sync.sh, update_website.sh)? (y/N): " REMOVE_SYNC

if [[ "$REMOVE_SYNC" =~ ^[Yy]$ ]]; then
    echo "Removing sync scripts and sync config..."
    rm -f "$HOME/.website_sync.sh" "$HOME/website_sync.log" "$HOME/.website_sync_config"
    rm -f "$SCRIPT_DIR/setup_sync.sh" \
          "$SCRIPT_DIR/start_sync.sh" \
          "$SCRIPT_DIR/stop_sync.sh" \
          "$SCRIPT_DIR/update_website.sh"
else
    echo "Keeping sync scripts! (You can rerun ./setup_sync.sh anytime to sync a new site)."
    rm -f "$HOME/.website_sync.sh" "$HOME/website_sync.log"
fi

echo "Removing website scripts..."
rm -f "$SCRIPT_DIR/install_dependencies_website.sh" \
      "$SCRIPT_DIR/setup_website.sh" \
      "$SCRIPT_DIR/start_website.sh" \
      "$SCRIPT_DIR/stop_website.sh" \
      "$SCRIPT_DIR/uninstall_website.sh"

echo "Uninstall complete."