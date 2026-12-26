#!/usr/bin/env bash
set -e

# Ensure destination exists
mkdir -p /home/ec2-user/nodeapp
chown -R ec2-user:ec2-user /home/ec2-user/nodeapp

# Install Node.js if not installed (Amazon Linux 2023)
if ! command -v node >/dev/null 2>&1; then
  dnf install -y nodejs
fi

# Install production dependencies
cd /home/ec2-user/nodeapp
sudo -u ec2-user npm ci --omit=dev
