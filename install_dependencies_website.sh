#!/data/data/com.termux/files/usr/bin/bash
set -e

echo "Updating Termux packages..."
pkg update -y && pkg upgrade -y

echo "Installing Nginx, Git, GitHub CLI, and Coreutils..."
pkg install -y nginx git gh coreutils

echo "All dependencies installed successfully!"