#!/data/data/com.termux/files/usr/bin/bash
set -e

if [ ! -f "$HOME/.website_sync_config" ]; then
    echo "Error: Run ./setup_sync.sh first."
    exit 1
fi

source "$HOME/.website_sync_config"

echo "Pulling latest changes from GitHub ($BRANCH)..."
rm -f "$SYNC_DIR/.git/index.lock"
git -C "$SYNC_DIR" fetch origin
git -C "$SYNC_DIR" reset --hard "origin/$BRANCH"
chmod -R 755 "$SYNC_DIR"

if pgrep -x nginx >/dev/null 2>&1; then
    nginx -s reload
fi

echo "Website updated successfully!"