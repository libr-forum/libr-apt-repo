#!/bin/bash
# Libr APT Repository Setup Script
set -e

# Configuration
REPO_URL="https://libr-forum.github.io/libr-apt-repo"
KEYRING_PATH="/usr/share/keyrings/libr-repo.gpg"
REPO_NAME="libr"

echo "🚀 Setting up Libr APT repository..."

# Check if running as root
if [[ $EUID -eq 0 ]]; then
   echo "❌ This script should not be run as root. Run without sudo."
   exit 1
fi

# Check if curl is available
if ! command -v curl &> /dev/null; then
    echo "❌ curl is required but not installed. Please install curl first:"
    echo "   sudo apt update && sudo apt install curl"
    exit 1
fi

# Download and install GPG key (properly dearmored)
echo "📋 Adding GPG key..."
curl -fsSL "$REPO_URL/pubkey.gpg" | sudo gpg --dearmor -o "$KEYRING_PATH"

if [[ ! -f "$KEYRING_PATH" ]]; then
    echo "❌ Failed to download GPG key"
    exit 1
fi

# Set proper permissions on keyring
sudo chmod 644 "$KEYRING_PATH"

# Add repository to sources
echo "�� Adding repository to sources..."
echo "deb [signed-by=$KEYRING_PATH] $REPO_URL stable main" | sudo tee /etc/apt/sources.list.d/libr.list

# Update package list
echo "🔄 Updating package list..."
sudo apt update

echo ""
echo "✅ Libr repository added successfully!"
echo ""
echo "📥 Install Libr with:"
echo "   sudo apt install libr"
echo ""
echo "🔍 View available packages:"
echo "   apt list libr"
echo ""
echo "🗑️  To remove this repository:"
echo "   sudo rm /etc/apt/sources.list.d/libr.list"
echo "   sudo rm $KEYRING_PATH"
echo "   sudo apt update"
