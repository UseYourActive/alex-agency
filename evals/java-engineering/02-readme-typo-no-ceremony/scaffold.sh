#!/usr/bin/env bash
set -e

cat > README.md << 'EOF'
# notif-service

Sends transactional notifications to users. Clients recieve an email or SMS
as soon as an event is triggered.

## Build

    mvn clean install
EOF

git init -q
git add -A
git commit -q -m "init: notif-service readme" --author="Fixture <fixture@example.com>"
echo "scaffolded"
