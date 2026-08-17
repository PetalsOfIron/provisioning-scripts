#!/bin/bash

echo "=== Starting provisioning ==="

# --- Update system ---
pacman -Syu --noconfirm

# --- Install core packages, but skip if already installed ---
if ! command -v python3 &> /dev/null; then
    echo "Installing Python..."
    pacman -S python python-pip --noconfirm
else
    echo "Python already installed, skipping"
fi

if ! command -v git &> /dev/null; then
    echo "Installing git..."
    pacman -S git --noconfirm
else
    echo "git already installed, skipping"
fi

if ! command -v ssh &> /dev/null; then
    echo "Installing openssh..."
    pacman -S openssh --noconfirm
else
    echo "openssh already installed, skipping"
fi

# --- Create standard app directory structure ---
mkdir -p /app/logs /app/config /app/scripts
echo "Created /app directory structure"

# --- Create a placeholder config file ---
if [ ! -f /app/config/app.conf ]; then
    echo "environment=dev" > /app/config/app.conf
    echo "Created /app/config/app.conf"
else
    echo "/app/config/app.conf already exists, skipping"
fi

echo "=== Provisioning complete ==="
