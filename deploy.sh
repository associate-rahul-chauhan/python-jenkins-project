#!/bin/bash
set -e

cd "$(dirname "$0")"

echo "========== Build Started =========="

# Stop old application
if [ -f app.pid ]; then
    kill "$(cat app.pid)" 2>/dev/null || true
    rm -f app.pid
fi

# Create virtual environment if missing
if [ ! -f venv/bin/python ]; then
    python3 -m venv venv
fi

# Install dependencies
venv/bin/python -m pip install -r requirements.txt

# Start Flask application in background
BUILD_ID=dontKillMe JENKINS_NODE_COOKIE=dontKillMe \
nohup venv/bin/python app.py > app.log 2>&1 &

echo $! > app.pid

# Verify application
sleep 3
curl -f http://localhost:5000/user

echo
echo "========== Build Successful =========="