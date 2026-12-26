#!/usr/bin/env bash
set -e

# Stop service if exists
if systemctl list-units --full -all | grep -Fq "nodeapp.service"; then
  sudo systemctl stop nodeapp.service || true
fi
