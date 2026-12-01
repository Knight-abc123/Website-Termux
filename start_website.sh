#!/data/data/com.termux/files/usr/bin/bash
set -e

if [ ! -f "$HOME/.website_config" ]; then
    echo "Error: Run ./setup_website.sh first."
    exit 1
fi

source "$HOME/.website_config"

if pgrep -x nginx >/dev/null 2>&1; then
    nginx -s reload
else
    nginx
fi

echo "Website is live at http://127.0.0.1:$PORT"