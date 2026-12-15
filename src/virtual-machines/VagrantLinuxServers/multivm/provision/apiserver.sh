#!/bin/bash

# Update package index
sudo apt-get update -y
sudo apt-get upgrade -y

# Install Python, pip, and Nginx
sudo apt-get install -y python3 python3-pip python3-venv nginx

# Create app directory and virtual environment
mkdir -p /opt/apiserver
cd /opt/apiserver
python3 -m venv venv
source venv/bin/activate
# --only-binary :all: prevents pip from building packages from source,
# which would otherwise execute setup scripts during installation
pip install --only-binary :all: fastapi uvicorn

# Create a minimal FastAPI app
tee /opt/apiserver/main.py > /dev/null << 'PYEOF'
from fastapi import FastAPI

app = FastAPI()

@app.get("/")
def root():
    return {"message": "apiserver is running"}

@app.get("/health")
def health():
    return {"status": "healthy"}
PYEOF

# Register FastAPI as a systemd service so it starts on boot
sudo tee /etc/systemd/system/apiserver.service > /dev/null << 'SVCEOF'
[Unit]
Description=FastAPI Application
After=network.target

[Service]
User=www-data
WorkingDirectory=/opt/apiserver
ExecStart=/opt/apiserver/venv/bin/uvicorn main:app --host 127.0.0.1 --port 8000
Restart=always

[Install]
WantedBy=multi-user.target
SVCEOF

# Configure Nginx to reverse proxy port 80 → uvicorn on 8000
sudo tee /etc/nginx/sites-available/apiserver > /dev/null << 'NGCONF'
server {
    listen 80;
    server_name _;

    location / {
        proxy_pass http://127.0.0.1:8000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
NGCONF

sudo ln -sf /etc/nginx/sites-available/apiserver /etc/nginx/sites-enabled/apiserver
sudo rm -f /etc/nginx/sites-enabled/default

sudo systemctl daemon-reload
sudo systemctl enable apiserver
sudo systemctl start apiserver
sudo systemctl enable nginx
sudo systemctl restart nginx
