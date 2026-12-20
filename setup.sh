#!/bin/bash

set -e

echo "Starting DevOps Monitor setup..."

# Install system dependencies
sudo apt update
sudo apt install -y python3 python3-venv python3-pip nginx curl

# Create dedicated service user if missing
if ! id devopsapp >/dev/null 2>&1; then
    sudo useradd --system --no-create-home --shell /usr/sbin/nologin devopsapp
fi

# Create application directory
sudo mkdir -p /opt/devops-monitor/app

# Copy application files
sudo cp app/app.py /opt/devops-monitor/app/
sudo cp requirements.txt /opt/devops-monitor/

# Configure environment variables if missing
if [ ! -f /etc/default/devops-monitor ]; then
    echo 'APP_NAME="DevOps Monitor - Production"' | sudo tee /etc/default/devops-monitor
fi

# Create virtual environment if missing
if [ ! -x /opt/devops-monitor/venv/bin/python ]; then
    sudo -u devopsapp python3 -m venv /opt/devops-monitor/venv
fi

# Install Python dependencies
sudo -u devopsapp /opt/devops-monitor/venv/bin/pip install -r /opt/devops-monitor/requirements.txt

# Set permissions
sudo chown -R devopsapp:devopsapp /opt/devops-monitor
sudo chmod -R 755 /opt/devops-monitor

# Configure systemd service
sudo tee /etc/systemd/system/devops-monitor.service > /dev/null <<'SERVICE'
[Unit]
Description=DevOps Monitor Flask Application
After=network.target

[Service]
User=devopsapp
Group=devopsapp
EnvironmentFile=/etc/default/devops-monitor
WorkingDirectory=/opt/devops-monitor
Environment="PATH=/opt/devops-monitor/venv/bin"
ExecStart=/opt/devops-monitor/venv/bin/gunicorn --workers 3 --bind 127.0.0.1:8000 --chdir /opt/devops-monitor/app app:app
Restart=always

[Install]
WantedBy=multi-user.target
SERVICE

# Configure Nginx reverse proxy
sudo tee /etc/nginx/sites-available/devops-monitor > /dev/null <<'NGINX'
server {
    listen 80;
    server_name localhost;

    location / {
        proxy_pass http://127.0.0.1:8000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
NGINX

# Enable Nginx site
sudo ln -sfn /etc/nginx/sites-available/devops-monitor /etc/nginx/sites-enabled/devops-monitor
sudo rm -f /etc/nginx/sites-enabled/default

# Validate Nginx configuration
sudo nginx -t

# Enable and restart services
sudo systemctl daemon-reload
sudo systemctl enable --now devops-monitor
sudo systemctl restart devops-monitor
sudo systemctl enable nginx
sudo systemctl restart nginx

echo "DevOps Monitor setup completed successfully!"
