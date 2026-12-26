#!/usr/bin/env bash
set -e

SERVICE_FILE="/etc/systemd/system/nodeapp.service"

# Create systemd service file if missing
if [ ! -f "$SERVICE_FILE" ]; then
  cat > "$SERVICE_FILE" <<'EOF'
[Unit]
Description=Node App Service (AWS CI/CD Lab)
After=network.target

[Service]
Type=simple
User=ec2-user
WorkingDirectory=/home/ec2-user/nodeapp
Environment=PORT=80
AmbientCapabilities=CAP_NET_BIND_SERVICE
ExecStart=/usr/bin/node /home/ec2-user/nodeapp/server.js
Restart=always
RestartSec=3

[Install]
WantedBy=multi-user.target
EOF
fi

# Reload systemd and start
systemctl daemon-reload
systemctl enable nodeapp.service
systemctl start nodeapp.service
systemctl status nodeapp.service --no-pager
