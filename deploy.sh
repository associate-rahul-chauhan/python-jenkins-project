#!/bin/bash
set -e   # koi command fail ho toh script wahin ruk jaye

# Jis folder mein ye script hai wahin kaam karo (Jenkins workspace)
cd "$(dirname "$0")"

# 1. Virtual environment banao (agar pehle se sahi nahi bana hai)
if [ ! -x venv/bin/pip ]; then
    rm -rf venv
    if ! python3 -m venv venv 2>/dev/null; then
        # python3-venv install nahi hai (apt ke bina): pip alag se laao
        echo "python3-venv nahi mila, pip alag se install kar raha hu..."
        rm -rf venv
        python3 -m venv --without-pip venv
        curl -sS https://bootstrap.pypa.io/get-pip.py | venv/bin/python
    fi
fi

# Packages install karo
venv/bin/pip install -q -r requirements.txt

# 2. Purani app chal rahi ho toh band karo
if [ -f app.pid ]; then
    kill "$(cat app.pid)" 2>/dev/null || true
    rm -f app.pid
fi

# 3. Nayi app background mein chalao
#    dontKillMe: warna Jenkins build khatam hote hi app ko band kar deta hai
BUILD_ID=dontKillMe JENKINS_NODE_COOKIE=dontKillMe \
    nohup venv/bin/python app.py > app.log 2>&1 &
echo $! > app.pid

# 4. Check karo app chal gayi ya nahi
sleep 3
curl -f http://localhost:5000/user
echo
echo "Deploy ho gaya. Logs: $(pwd)/app.log"
