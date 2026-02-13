#!/bin/bash

# Python Installation Script
echo "========================================="
echo "Installing Python..."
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
        sudo apt-get install -y python3 python3-pip python3-venv
        ;;
    centos|rhel|fedora)
        echo "Detected RedHat/CentOS/Fedora system"
        sudo yum install -y python3 python3-pip
        ;;
    *)
        echo "Unsupported OS: $OS"
        exit 1
        ;;
esac

# Verify installation
python3 --version
pip3 --version

echo "Python installation completed!"
echo "========================================="
