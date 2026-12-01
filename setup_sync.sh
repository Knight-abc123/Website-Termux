#!/data/data/com.termux/files/usr/bin/bash
set -e

SYNC_CONFIG="$HOME/.website_sync_config"
DEFAULT_DIR="$HOME/website"
if [ -f "$HOME/.website_config" ]; then
    source "$HOME/.website_config"
    DEFAULT_DIR="${SITE_DIR:-$HOME/website}"
fi

echo "=== GitHub Remote Sync Setup ==="
echo ""

read -p "Enter path to website folder [default: $DEFAULT_DIR]: " TARGET_DIR
TARGET_DIR=${TARGET_DIR:-$DEFAULT_DIR}
TARGET_DIR="${TARGET_DIR/#\~/$HOME}"

if [ ! -d "$TARGET_DIR" ]; then
    mkdir -p "$TARGET_DIR"
fi

# Ensure GitHub CLI is logged in
if ! gh auth status >/dev/null 2>&1; then
    echo "Please log in to GitHub:"
    gh auth login
fi

# FIXED: Safely configure Git credential helper without triggering path bugs
git config --global credential.helper "!gh auth git-credential"

# Ensure Git author identity is configured
CUR_NAME=$(git config --global user.name 2>/dev/null || true)
CUR_EMAIL=$(git config --global user.email 2>/dev/null || true)

if [ -z "$CUR_NAME" ]; then
    GH_USER=$(gh api user -q '.login' 2>/dev/null || echo "Termux User")
    read -p "Enter your Git name [default: $GH_USER]: " GIT_NAME
    git config --global user.name "${GIT_NAME:-$GH_USER}"
fi

if [ -z "$CUR_EMAIL" ]; then
    GH_ID=$(gh api user -q '.id' 2>/dev/null || true)
    GH_USER=$(gh api user -q '.login' 2>/dev/null || true)
    DEFAULT_EMAIL="termux@localhost"
    if [ -n "$GH_ID" ] && [ -n "$GH_USER" ]; then
        DEFAULT_EMAIL="${GH_ID}+${GH_USER}@users.noreply.github.com"
    fi
    read -p "Enter your Git email [default: $DEFAULT_EMAIL]: " GIT_EMAIL
    git config --global user.email "${GIT_EMAIL:-$DEFAULT_EMAIL}"
fi

echo ""
read -p "Enter GitHub repository URL for your WEBSITE (e.g. https://github.com/user/my-site.git): " REPO_URL
if [ -z "$REPO_URL" ]; then
    echo "Error: Repository URL cannot be empty."
    exit 1
fi

read -p "Enter branch name [default: main]: " BRANCH
BRANCH=${BRANCH:-main}

echo ""
echo "How should this folder sync with the repository?"
echo "  1) Override GitHub repo with the current local website (use this for new/replaced sites)"
echo "  2) Clone/pull an existing website down from the GitHub repo (overwrites local folder)"
echo ""
read -p "Choose [1-2, default: 1]: " SYNC_MODE
SYNC_MODE=${SYNC_MODE:-1}

if [ "$SYNC_MODE" = "2" ]; then
    echo "Cloning $REPO_URL into $TARGET_DIR..."
    rm -rf "$TARGET_DIR"
    git clone -b "$BRANCH" "$REPO_URL" "$TARGET_DIR"
else
    if [ -z "$(ls -A "$TARGET_DIR" 2>/dev/null)" ]; then
        echo "Error: $TARGET_DIR is empty. Add website files or choose option 2."
        exit 1
    fi
    echo "Overriding remote repo ($BRANCH) with files from $TARGET_DIR..."
    rm -rf "$TARGET_DIR/.git"
    git -C "$TARGET_DIR" init -b "$BRANCH"
    git -C "$TARGET_DIR" remote add origin "$REPO_URL"
    git -C "$TARGET_DIR" add -A
    git -C "$TARGET_DIR" commit -m "Sync website from Termux"
    git -C "$TARGET_DIR" push -u --force origin "$BRANCH"
fi

chmod -R 755 "$TARGET_DIR"

cat << EOF > "$SYNC_CONFIG"
SYNC_DIR="$TARGET_DIR"
REPO_URL="$REPO_URL"
BRANCH="$BRANCH"
EOF

cat << 'SYNCEOF' > "$HOME/.website_sync.sh"
#!/data/data/com.termux/files/usr/bin/bash
source "$HOME/.website_sync_config"
export GIT_TERMINAL_PROMPT=0
FIRST_CHECK=1

echo "[$(date +'%T')] Starting GitHub auto-sync for $SYNC_DIR ($BRANCH)..."

while true; do
    rm -f "$SYNC_DIR/.git/index.lock"

    if timeout 15 git -C "$SYNC_DIR" fetch origin >/dev/null 2>&1; then
        BEHIND=$(git -C "$SYNC_DIR" rev-list HEAD..origin/"$BRANCH" --count 2>/dev/null)

        if [ "${BEHIND:-0}" -gt 0 ]; then
            echo "[$(date +'%T')] $BEHIND new commit(s) detected. Updating site..."
            git -C "$SYNC_DIR" reset --hard origin/"$BRANCH"
            chmod -R 755 "$SYNC_DIR"
            echo "[$(date +'%T')] Site updated!"
        elif [ "$FIRST_CHECK" -eq 1 ]; then
            echo "[$(date +'%T')] Synced and up to date. Watching GitHub every 30s..."
            FIRST_CHECK=0
        fi
    else
        echo "[$(date +'%T')] Network/fetch failed or timed out. Retrying in 30s..."
    fi

    sleep 30
done
SYNCEOF
chmod +x "$HOME/.website_sync.sh"

echo ""
echo "Sync configured! Run ./start_sync.sh to start automatic GitHub syncing."