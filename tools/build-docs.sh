#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
for lang in ja en; do
  for d in assets stylesheets; do
    rm -rf "docs/$lang/$d"
    cp -R "docs/$d" "docs/$lang/$d"
  done
done
[ "${1:-}" = "sync" ] && exit 0
rm -rf site
zensical build
zensical build -f zensical.en.toml
cat > site/index.html <<'EOF'
<!doctype html>
<html lang="ja">
  <head>
    <meta charset="utf-8">
    <link rel="canonical" href="/ja/">
    <meta http-equiv="refresh" content="0; url=/ja/">
    <title>MenSharp Docs</title>
    <script>location.replace("/ja/")</script>
  </head>
  <body>
    <p><a href="/ja/">日本語</a> · <a href="/en/">English</a></p>
  </body>
</html>
EOF
