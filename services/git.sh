#!/bin/bash

# Git Installation Script
echo "========================================="
echo "Installing Git..."
echo "========================================="

if [ -f /etc/os-release ]; then
    . /etc/os-release
    OS=$ID
else
    echo "Cannot detect OS"
    exit 1
fi

case $OS in
    ubuntu|debian)
        echo "Detected Debian/Ubuntu system"
        sudo apt-get update
        sudo apt-get install -y git
        ;;
    centos|rhel|fedora)
        echo "Detected RedHat/CentOS/Fedora system"
        sudo yum install -y git
        ;;
    *)
        echo "Unsupported OS: $OS"
        exit 1
        ;;
esac

# Verify installation
git --version

echo "Git installation completed!"
echo "========================================="
