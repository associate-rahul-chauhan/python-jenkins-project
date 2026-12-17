#!/bin/bash

set -e

# Jenkins workspace
cd "$(dirname "$0")"

echo "========== Deployment Started =========="

# 1. Check Python
echo "Checking Python version..."
python3 --version

# 2. Create virtual environment
echo "Creating Virtual Environment..."

if [ ! -x venv/bin/python ]; then
    rm -rf venv
    python3 -m venv venv
fi

# 3. Install dependencies
echo "Installing Python dependencies..."

venv/bin/python -m pip install --upgrade pip
venv/bin/python -m pip install -r requirements.txt

# 4. Stop previous application
echo "Stopping Previous Application..."

if [ -f app.pid ]; then
    kill "$(cat app.pid)" 2>/dev/null || true
    rm -f app.pid
fi

# 5. Start Flask application
echo "Starting Flask Application..."

BUILD_ID=dontKillMe JENKINS_NODE_COOKIE=dontKillMe \
nohup venv/bin/python app.py > app.log 2>&1 &

echo $! > app.pid

# 6. Health Check
echo "Checking Application..."

sleep 5

curl -f http://localhost:5000/user

echo
echo "========== Deployment Successful =========="