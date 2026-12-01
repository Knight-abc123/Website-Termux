#!/data/data/com.termux/files/usr/bin/bash
set -e

SITE_DIR="$HOME/website"
CONFIG_FILE="$HOME/.website_config"

echo "=== Termux Website Setup ==="
echo ""

read -p "Enter your website name/title [default: My Website]: " SITE_TITLE
SITE_TITLE=${SITE_TITLE:-My Website}

read -p "Enter port to host on [default: 8085]: " PORT
PORT=${PORT:-8085}

echo ""
echo "Choose a homepage template style (Optional):"
echo "  1) Style 1 (GitHub       | Dark developer & project showcase)"
echo "  2) Style 2 (YouTube      | Dark media hub & thumbnail grid)"
echo "  3) Style 3 (Edu Platform | Light modern showcase with feature cards)"
echo "  4) Skip / None    (Leave folder empty or keep existing files)"
echo ""
read -p "Select option [1-4, default: 4]: " TEMPLATE_CHOICE
TEMPLATE_CHOICE=${TEMPLATE_CHOICE:-4}

mkdir -p "$SITE_DIR"

# Generate chosen template (if not skipped)
case "$TEMPLATE_CHOICE" in
  1)
    echo "Generating GitHub-style template..."
    cat << 'CSSEOF' > "$SITE_DIR/style.css"
:root { --bg: #0d1117; --header: #010409; --surface: #161b22; --border: #30363d; --text: #e6edf3; --muted: #8b949e; --blue: #58a6ff; --green: #238636; --green-hover: #2ea043; }
* { box-sizing: border-box; margin: 0; padding: 0; }
body { background: var(--bg); color: var(--text); font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Helvetica, Arial, sans-serif; line-height: 1.5; }
a { color: var(--blue); text-decoration: none; }
a:hover { text-decoration: underline; }
.gh-header { background: var(--header); border-bottom: 1px solid var(--border); padding: 14px 24px; display: flex; justify-content: space-between; align-items: center; }
.gh-brand { display: flex; align-items: center; gap: 10px; font-weight: 600; color: var(--text); font-size: 1rem; }
.gh-brand:hover { text-decoration: none; }
.gh-badge { border: 1px solid var(--border); color: var(--muted); font-size: 0.72rem; padding: 2px 8px; border-radius: 12px; }
.gh-nav { display: flex; gap: 18px; font-size: 0.88rem; }
.gh-nav a { color: var(--text); }
.container { max-width: 1040px; margin: 28px auto; padding: 0 20px 60px; display: grid; grid-template-columns: 260px 1fr; gap: 28px; }
.sidebar .avatar-box { width: 100%; aspect-ratio: 1/1; background: var(--surface); border: 1px solid var(--border); border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 4rem; margin-bottom: 16px; }
.sidebar h1 { font-size: 1.5rem; margin-bottom: 4px; }
.sidebar .handle { color: var(--muted); font-size: 1.05rem; font-weight: 300; margin-bottom: 14px; }
.sidebar .bio { font-size: 0.92rem; margin-bottom: 16px; color: var(--text); }
.btn-green { display: block; text-align: center; background: var(--green); color: #fff; font-weight: 600; padding: 8px 14px; border-radius: 6px; border: 1px solid rgba(240,246,252,0.1); font-size: 0.9rem; }
.btn-green:hover { background: var(--green-hover); text-decoration: none; }
.readme-box { background: var(--bg); border: 1px solid var(--border); border-radius: 6px; margin-bottom: 24px; }
.readme-top { background: var(--surface); border-bottom: 1px solid var(--border); padding: 10px 16px; font-family: monospace; font-size: 0.82rem; color: var(--text); border-radius: 6px 6px 0 0; }
.readme-body { padding: 22px; }
.readme-body h2 { font-size: 1.35rem; border-bottom: 1px solid var(--border); padding-bottom: 8px; margin-bottom: 12px; }
.readme-body p { color: var(--muted); font-size: 0.95rem; margin-bottom: 10px; }
.section-label { font-size: 0.95rem; font-weight: 600; margin-bottom: 12px; }
.repo-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(260px, 1fr)); gap: 16px; }
.repo-card { background: var(--bg); border: 1px solid var(--border); border-radius: 6px; padding: 16px; display: flex; flex-direction: column; justify-content: space-between; }
.repo-card h3 { font-size: 0.95rem; margin-bottom: 6px; }
.repo-card p { color: var(--muted); font-size: 0.84rem; margin-bottom: 14px; }
.lang { display: flex; align-items: center; gap: 6px; font-size: 0.78rem; color: var(--muted); }
.dot { width: 10px; height: 10px; border-radius: 50%; display: inline-block; }
@media (max-width: 768px) { .container { grid-template-columns: 1fr; } .sidebar .avatar-box { width: 110px; } }
CSSEOF

    cat << 'HTMLEOF' > "$SITE_DIR/index.html"
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>__SITE_TITLE__</title>
  <link rel="stylesheet" href="/style.css">
</head>
<body>
  <header class="gh-header">
    <a href="/" class="gh-brand">
      <svg height="24" viewBox="0 0 16 16" width="24" fill="#e6edf3"><path d="M8 0c4.42 0 8 3.58 8 8a8.013 8.013 0 0 1-5.45 7.59c-.4.08-.55-.17-.55-.38 0-.27.01-1.13.01-2.2 0-.75-.25-1.23-.54-1.48 1.78-.2 3.65-.88 3.65-3.95 0-.88-.31-1.59-.82-2.15.08-.2.36-1.02-.08-2.12 0 0-.67-.22-2.2.82-.64-.18-1.32-.27-2-.27-.68 0-1.36.09-2 .27-1.53-1.03-2.2-.82-2.2-.82-.44 1.1-.16 1.92-.08 2.12-.51.56-.82 1.28-.82 2.15 0 3.06 1.86 3.75 3.64 3.95-.23.2-.44.55-.51 1.07-.46.21-1.61.55-2.33-.66-.15-.24-.6-.83-1.23-.82-.67.01-.27.38.01.53.34.19.73.9.82 1.13.16.45.68 1.31 2.69.94 0 .67.01 1.3.01 1.49 0 .21-.15.45-.55.38A7.995 7.995 0 0 1 0 8c0-4.42 3.58-8 8-8Z"></path></svg>
      <span>__SITE_TITLE__</span>
      <span class="gh-badge">Self-Hosted</span>
    </a>
    <nav class="gh-nav">
      <a href="#readme">Overview</a>
      <a href="#pinned">Projects</a>
    </nav>
  </header>
  <main class="container">
    <aside class="sidebar">
      <div class="avatar-box">⚡</div>
      <h1>__SITE_TITLE__</h1>
      <div class="handle">Open Source & Self-Hosted</div>
      <p class="bio">Running live on Android via Termux & Nginx. Zero trackers, fast static delivery.</p>
      <a href="#pinned" class="btn-green">View Projects</a>
    </aside>
    <section>
      <div id="readme" class="readme-box">
        <div class="readme-top">README.md</div>
        <div class="readme-body">
          <h2>Hi there 👋 Welcome to __SITE_TITLE__</h2>
          <p>This homepage was generated cleanly with zero tracking scripts or third-party bloat.</p>
          <p>Edit <code>index.html</code> and <code>style.css</code> inside <code>~/website</code>, or connect a GitHub repo using <code>setup_sync.sh</code>.</p>
        </div>
      </div>
      <div id="pinned" class="section-label">Pinned Projects</div>
      <div class="repo-grid">
        <div class="repo-card">
          <div><h3><a href="#">termux-web-host</a></h3><p>Lightweight static site hosted on an Android smartphone with Nginx.</p></div>
          <div class="lang"><span class="dot" style="background:#89e051"></span>Shell</div>
        </div>
        <div class="repo-card">
          <div><h3><a href="#">my-portfolio</a></h3><p>Personal website, notes, and open-source links.</p></div>
          <div class="lang"><span class="dot" style="background:#e34c26"></span>HTML / CSS</div>
        </div>
      </div>
    </section>
  </main>
</body>
</html>
HTMLEOF
    ;;
  2)
    echo "Generating YouTube-style template..."
    cat << 'CSSEOF' > "$SITE_DIR/style.css"
:root { --bg: #0f0f0f; --surface: #1f1f1f; --chip: #272727; --border: #303030; --text: #f1f1f1; --muted: #aaaaaa; --accent: #ff0033; }
* { box-sizing: border-box; margin: 0; padding: 0; }
body { background: var(--bg); color: var(--text); font-family: system-ui, -apple-system, Roboto, sans-serif; line-height: 1.5; }
a { color: inherit; text-decoration: none; }
.topbar { position: sticky; top: 0; z-index: 100; background: rgba(15,15,15,0.96); display: flex; justify-content: space-between; align-items: center; padding: 10px 20px; gap: 16px; border-bottom: 1px solid #222; }
.brand { display: flex; align-items: center; gap: 8px; font-weight: 700; font-size: 1.15rem; letter-spacing: -0.02em; }
.play-badge { background: var(--accent); color: #fff; padding: 3px 9px; border-radius: 6px; font-size: 0.78rem; }
.search-mock { flex: 1; max-width: 480px; display: flex; background: #121212; border: 1px solid var(--border); border-radius: 40px; padding: 7px 16px; color: var(--muted); font-size: 0.9rem; }
.nav-cta { background: var(--chip); padding: 8px 16px; border-radius: 20px; font-size: 0.85rem; font-weight: 600; transition: background 0.15s; }
.nav-cta:hover { background: #3f3f3f; }
.chips { display: flex; gap: 10px; padding: 14px 20px; overflow-x: auto; max-width: 1280px; margin: 0 auto; }
.chip { background: var(--chip); color: var(--text); border: none; padding: 7px 14px; border-radius: 8px; font-size: 0.85rem; font-weight: 500; cursor: pointer; white-space: nowrap; }
.chip.active, .chip:hover { background: var(--text); color: var(--bg); }
.container { max-width: 1280px; margin: 0 auto; padding: 10px 20px 60px; }
.hero-banner { background: linear-gradient(135deg, #27090f 0%, #181818 60%); border: 1px solid var(--border); border-radius: 14px; padding: 40px 28px; margin-bottom: 28px; display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: 20px; }
.hero-banner h1 { font-size: clamp(1.6rem, 4vw, 2.4rem); margin-bottom: 8px; }
.hero-banner p { color: var(--muted); max-width: 600px; }
.btn-red { background: var(--accent); color: #fff; padding: 10px 22px; border-radius: 24px; font-weight: 600; font-size: 0.9rem; display: inline-block; margin-top: 14px; }
.btn-red:hover { background: #d9002b; }
.grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 20px; }
.card { cursor: pointer; }
.thumb { aspect-ratio: 16/9; background: linear-gradient(135deg, #262626, #161616); border-radius: 12px; position: relative; display: flex; align-items: center; justify-content: center; font-size: 2.2rem; border: 1px solid #262626; overflow: hidden; transition: border-radius 0.2s; }
.card:hover .thumb { border-radius: 4px; border-color: #444; }
.duration { position: absolute; bottom: 8px; right: 8px; background: rgba(0,0,0,0.85); color: #fff; font-size: 0.75rem; font-weight: 600; padding: 2px 6px; border-radius: 4px; }
.meta { display: flex; gap: 12px; margin-top: 12px; }
.avatar { width: 36px; height: 36px; border-radius: 50%; background: var(--accent); color: #fff; display: flex; align-items: center; justify-content: center; font-weight: 700; flex-shrink: 0; }
.meta h3 { font-size: 0.98rem; margin-bottom: 4px; }
.meta p { color: var(--muted); font-size: 0.82rem; }
@media (max-width: 640px) { .search-mock { display: none; } }
CSSEOF

    cat << 'HTMLEOF' > "$SITE_DIR/index.html"
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>__SITE_TITLE__</title>
  <link rel="stylesheet" href="/style.css">
</head>
<body>
  <header class="topbar">
    <a href="/" class="brand"><span class="play-badge">▶</span><span>__SITE_TITLE__</span></a>
    <div class="search-mock">Search projects, posts, and media...</div>
    <a href="#projects" class="nav-cta">Explore</a>
  </header>
  <div class="chips">
    <button class="chip active" onclick="filterCards('all', this)">All</button>
    <button class="chip" onclick="filterCards('projects', this)">Projects</button>
    <button class="chip" onclick="filterCards('media', this)">Media</button>
    <button class="chip" onclick="filterCards('about', this)">About</button>
  </div>
  <main class="container">
    <section class="hero-banner">
      <div>
        <h1>Welcome to __SITE_TITLE__</h1>
        <p>Self-hosted directly on Android with Termux & Nginx. Edit index.html and style.css anytime to customize your channel.</p>
        <a href="#projects" class="btn-red">Browse Content</a>
      </div>
    </section>
    <section id="projects" class="grid">
      <article class="card" data-cat="projects">
        <div class="thumb">⚡<span class="duration">NEW</span></div>
        <div class="meta"><div class="avatar">A</div><div><h3>Featured Project Showcase</h3><p>__SITE_TITLE__ • Self-Hosted</p></div></div>
      </article>
      <article class="card" data-cat="media">
        <div class="thumb">🎬<span class="duration">10:24</span></div>
        <div class="meta"><div class="avatar">B</div><div><h3>Media & Video Collection</h3><p>__SITE_TITLE__ • Updated today</p></div></div>
      </article>
      <article class="card" data-cat="about">
        <div class="thumb">📱<span class="duration">GUIDE</span></div>
        <div class="meta"><div class="avatar">C</div><div><h3>Running on Termux Android</h3><p>__SITE_TITLE__ • Open Source</p></div></div>
      </article>
    </section>
  </main>
  <script>
    function filterCards(cat, btn) {
      document.querySelectorAll('.chip').forEach(c => c.classList.remove('active'));
      btn.classList.add('active');
      document.querySelectorAll('.card').forEach(card => {
        card.style.display = (cat === 'all' || card.dataset.cat === cat) ? 'block' : 'none';
      });
    }
  </script>
</body>
</html>
HTMLEOF
    ;;
  3)
    echo "Generating NepalAmer-style template..."
    cat << 'CSSEOF' > "$SITE_DIR/style.css"
:root { --bg: #f8fafc; --white: #ffffff; --ink: #0f172a; --muted: #475569; --primary: #4f46e5; --primary-soft: #eef2ff; --border: #e2e8f0; }
* { box-sizing: border-box; margin: 0; padding: 0; }
body { background: var(--bg); color: var(--ink); font-family: system-ui, -apple-system, sans-serif; line-height: 1.6; }
a { color: inherit; text-decoration: none; }
.navbar { background: var(--white); border-bottom: 1px solid var(--border); position: sticky; top: 0; z-index: 100; }
.nav-inner { max-width: 1120px; margin: 0 auto; padding: 14px 20px; display: flex; justify-content: space-between; align-items: center; }
.brand { font-weight: 800; font-size: 1.2rem; color: var(--ink); }
.nav-links { display: flex; gap: 22px; align-items: center; font-size: 0.92rem; color: var(--muted); }
.nav-links a:hover { color: var(--primary); }
.nav-btn { background: var(--primary); color: #fff !important; padding: 8px 18px; border-radius: 8px; font-weight: 600; }
.hero { max-width: 1120px; margin: 0 auto; padding: 64px 20px 44px; text-align: center; }
.badge { display: inline-block; background: var(--primary-soft); color: var(--primary); font-weight: 700; font-size: 0.8rem; padding: 6px 14px; border-radius: 99px; margin-bottom: 18px; }
.hero h1 { font-size: clamp(2rem, 5vw, 3.2rem); font-weight: 800; letter-spacing: -0.02em; margin-bottom: 16px; }
.hero p { color: var(--muted); max-width: 640px; margin: 0 auto 28px; font-size: 1.05rem; }
.hero-btns { display: flex; justify-content: center; gap: 12px; flex-wrap: wrap; }
.btn-primary { background: var(--primary); color: #fff; padding: 12px 26px; border-radius: 10px; font-weight: 600; }
.btn-outline { background: var(--white); color: var(--ink); border: 1px solid var(--border); padding: 12px 26px; border-radius: 10px; font-weight: 600; }
.stats { max-width: 1000px; margin: 20px auto 50px; padding: 0 20px; display: grid; grid-template-columns: repeat(auto-fit, minmax(180px, 1fr)); gap: 16px; }
.stat-card { background: var(--white); border: 1px solid var(--border); border-radius: 14px; padding: 24px 16px; text-align: center; box-shadow: 0 4px 16px rgba(15,23,42,0.04); }
.stat-card h2 { font-size: 2rem; color: var(--primary); font-weight: 800; }
.stat-card p { color: var(--muted); font-size: 0.88rem; margin-top: 4px; }
.section { max-width: 1120px; margin: 0 auto; padding: 30px 20px 60px; }
.section-title { text-align: center; font-size: 1.8rem; font-weight: 800; margin-bottom: 30px; }
.cards { display: grid; grid-template-columns: repeat(auto-fit, minmax(260px, 1fr)); gap: 20px; }
.card { background: var(--white); border: 1px solid var(--border); border-radius: 16px; padding: 26px; box-shadow: 0 4px 20px rgba(15,23,42,0.05); }
.card-icon { font-size: 1.8rem; margin-bottom: 12px; display: block; }
.card h3 { font-size: 1.12rem; margin-bottom: 8px; }
.card p { color: var(--muted); font-size: 0.92rem; }
.cta-box { max-width: 1080px; margin: 20px auto 60px; background: var(--ink); color: #fff; border-radius: 18px; padding: 48px 24px; text-align: center; }
.cta-box h2 { font-size: 1.8rem; margin-bottom: 10px; }
.cta-box p { color: #cbd5e1; margin-bottom: 22px; }
footer { border-top: 1px solid var(--border); background: var(--white); padding: 28px 20px; text-align: center; color: var(--muted); font-size: 0.88rem; }
@media (max-width: 640px) { .nav-links a:not(.nav-btn) { display: none; } }
CSSEOF

    cat << 'HTMLEOF' > "$SITE_DIR/index.html"
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>__SITE_TITLE__</title>
  <link rel="stylesheet" href="/style.css">
</head>
<body>
  <header class="navbar">
    <div class="nav-inner">
      <a href="/" class="brand">__SITE_TITLE__</a>
      <nav class="nav-links">
        <a href="#features">Features</a>
        <a href="#about">About</a>
        <a href="#contact" class="nav-btn">Get Started</a>
      </nav>
    </div>
  </header>
  <section class="hero">
    <span class="badge">SELF-HOSTED PORTFOLIO</span>
    <h1>Welcome to __SITE_TITLE__</h1>
    <p>A clean, modern landing page designed for clarity, structured showcase cards, and fast performance on any device.</p>
    <div class="hero-btns">
      <a href="#features" class="btn-primary">Explore Work</a>
      <a href="#contact" class="btn-outline">Contact Me</a>
    </div>
  </section>
  <section class="stats">
    <div class="stat-card"><h2>3+</h2><p>Years of Experience</p></div>
    <div class="stat-card"><h2>100%</h2><p>Open Source Stack</p></div>
    <div class="stat-card"><h2>0</h2><p>Third-Party Trackers</p></div>
    <div class="stat-card"><h2>24/7</h2><p>Termux Powered</p></div>
  </section>
  <section id="features" class="section">
    <h2 class="section-title">Structured Showcase</h2>
    <div class="cards">
      <div class="card"><span class="card-icon">📚</span><h3>Clear Roadmap</h3><p>Present your courses, tutorials, or flagship projects in clean elevated cards.</p></div>
      <div class="card"><span class="card-icon">🎓</span><h3>Interactive Focus</h3><p>Designed for readability and high contrast across mobile and desktop screens.</p></div>
      <div class="card"><span class="card-icon">⭐</span><h3>Easy to Customize</h3><p>Edit index.html or sync directly from your GitHub repository anytime.</p></div>
    </div>
  </section>
  <div id="about" class="section">
    <div id="contact" class="cta-box">
      <h2>Ready to Customize Your Site?</h2>
      <p>Update your content locally or connect it to GitHub using setup_sync.sh.</p>
      <a href="/" class="btn-primary">Back to Top</a>
    </div>
  </div>
  <footer>© 2026 __SITE_TITLE__. Hosted on Termux Android.</footer>
</body>
</html>
HTMLEOF
    ;;
  *)
    echo "Skipping templates. Leaving $SITE_DIR empty/untouched."
    ;;
esac

# Inject custom site title if template was generated
if [ "$TEMPLATE_CHOICE" != "4" ] && [ -f "$SITE_DIR/index.html" ]; then
    SAFE_TITLE=$(printf '%s\n' "$SITE_TITLE" | sed 's/[&/\]/\\&/g')
    sed -i "s/__SITE_TITLE__/$SAFE_TITLE/g" "$SITE_DIR/index.html"
fi

chmod -R 755 "$SITE_DIR"

# Save website config
cat << EOF > "$CONFIG_FILE"
SITE_DIR="$SITE_DIR"
PORT="$PORT"
EOF

# Backup original nginx.conf once
if [ -f "$PREFIX/etc/nginx/nginx.conf" ] && [ ! -f "$PREFIX/etc/nginx/nginx.conf.bak" ]; then
    cp "$PREFIX/etc/nginx/nginx.conf" "$PREFIX/etc/nginx/nginx.conf.bak"
fi

# Configure Nginx with clean URLs, CSS cache-control, and .git protection
cat << EOF > "$PREFIX/etc/nginx/nginx.conf"
worker_processes  1;

events {
    worker_connections  1024;
}

http {
    include       mime.types;
    default_type  application/octet-stream;

    sendfile           on;
    keepalive_timeout  65;

    server {
        listen       $PORT;
        server_name  localhost;
        root         $SITE_DIR;
        index        index.html;
        absolute_redirect off;

        gzip on;
        gzip_types text/plain text/css application/javascript font/woff2;

        location ~* \.css\$ {
            add_header Cache-Control "no-cache, must-revalidate";
        }

        location ~ /\. {
            deny all;
        }

        if (\$request_uri ~ ^/(index|home)(\.html)?\$) {
            return 301 /;
        }
        if (\$request_uri ~ ^/(.+)\.html\$) {
            return 301 /\$1;
        }

        location / {
            try_files \$uri \$uri.html \$uri/ =404;
        }

        error_page   500 502 503 504  /50x.html;
        location = /50x.html {
            root   $PREFIX/share/nginx/html;
        }
    }
}
EOF

nginx -t
echo ""
echo "Website setup complete in $SITE_DIR! Run ./start_website.sh to launch."
