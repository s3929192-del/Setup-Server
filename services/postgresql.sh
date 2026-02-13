#!/bin/bash

# PostgreSQL Installation Script
echo "========================================="
echo "Installing PostgreSQL..."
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
        sudo apt-get install -y postgresql postgresql-contrib
        ;;
    centos|rhel|fedora)
        echo "Detected RedHat/CentOS/Fedora system"
        sudo yum install -y postgresql-server postgresql-contrib
        sudo postgresql-setup --initdb
        ;;
    *)
        echo "Unsupported OS: $OS"
        exit 1
        ;;
esac

# Start and enable PostgreSQL
sudo systemctl start postgresql
sudo systemctl enable postgresql

echo "PostgreSQL installation completed!"
echo "========================================="
