#!/bin/bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"

if [ "$EUID" -ne 0 ]; then
    echo "Please run this script using sudo."
    exit 1
fi

if [ ! -f "$PROJECT_DIR/app/app.py" ]; then
    echo "Error: Application files not found."
    exit 1
fi

echo "Starting DevOps application setup..."

apt-get update
apt-get install -y python3 python3-venv python3-pip nginx openssh-server ufw curl

# Create dedicated service user
if ! id devops >/dev/null 2>&1; then
    useradd --system --create-home \
        --home-dir /opt/devops-app \
        --shell /usr/sbin/nologin devops
fi

# Create directories
mkdir -p /opt/devops-app/app
mkdir -p /opt/devops-app/scripts
mkdir -p /etc/devops-app
mkdir -p /var/log/devops-app
mkdir -p /var/lib/devops-app

# Copy application and monitoring files
cp -r "$PROJECT_DIR/app/." /opt/devops-app/app/
cp "$PROJECT_DIR/scripts/monitor.sh" /opt/devops-app/scripts/

# Set up Python environment
python3 -m venv /opt/devops-app/venv
/opt/devops-app/venv/bin/pip install --upgrade pip
/opt/devops-app/venv/bin/pip install \
    -r /opt/devops-app/app/requirements.txt

# Create environment configuration if missing
if [ ! -f /etc/devops-app/devops-app.env ]; then
    cat > /etc/devops-app/devops-app.env <<'EOF'
APP_NAME=DevOps Server Monitor
APP_VERSION=1.0
APP_ENV=production
EOF
fi

# Install service and Nginx configuration
cp "$PROJECT_DIR/systemd/devops-app.service" \
    /etc/systemd/system/devops-app.service

cp "$PROJECT_DIR/nginx/devops-app" \
    /etc/nginx/sites-available/devops-app

ln -sfn /etc/nginx/sites-available/devops-app \
    /etc/nginx/sites-enabled/devops-app

rm -f /etc/nginx/sites-enabled/default

# Permissions
chown -R devops:devops /opt/devops-app
chown devops:devops /var/log/devops-app /var/lib/devops-app
chown root:devops /etc/devops-app
chmod 750 /opt/devops-app /opt/devops-app/app
chmod 750 /opt/devops-app/scripts
chmod 640 /etc/devops-app/devops-app.env
chmod 750 /opt/devops-app/scripts/monitor.sh

# Start services
systemctl daemon-reload
systemctl enable --now ssh
systemctl enable --now devops-app
nginx -t
systemctl enable --now nginx

echo "Setup completed successfully."
echo "Application health check:"
curl -fsS http://127.0.0.1/health

echo
echo "DevOps application setup finished."
