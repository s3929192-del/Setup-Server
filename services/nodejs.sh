#!/bin/bash

# Node.js Installation Script
echo "========================================="
echo "Installing Node.js..."
echo "========================================="

if [ -f /etc/os-release ]; then
    . /etc/os-release
    OS=$ID
else
    echo "Cannot detect OS"
    exit 1
fi

# Using NodeSource repository for latest LTS
NODE_MAJOR=20

case $OS in
    ubuntu|debian)
        echo "Detected Debian/Ubuntu system"
        sudo apt-get update
        sudo apt-get install -y ca-certificates curl gnupg
        sudo mkdir -p /etc/apt/keyrings
        curl -fsSL https://deb.nodesource.com/gpgkey/nodesource-repo.gpg.key | sudo gpg --dearmor -o /etc/apt/keyrings/nodesource.gpg
        echo "deb [signed-by=/etc/apt/keyrings/nodesource.gpg] https://deb.nodesource.com/node_$NODE_MAJOR.x nodistro main" | sudo tee /etc/apt/sources.list.d/nodesource.list
        sudo apt-get update
        sudo apt-get install -y nodejs
        ;;
    centos|rhel|fedora)
        echo "Detected RedHat/CentOS/Fedora system"
        curl -fsSL https://rpm.nodesource.com/setup_$NODE_MAJOR.x | sudo bash -
        sudo yum install -y nodejs
        ;;
    *)
        echo "Unsupported OS: $OS"
        exit 1
        ;;
esac

# Verify installation
node --version
npm --version

echo "Node.js installation completed!"
echo "========================================="
