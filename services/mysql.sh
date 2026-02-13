#!/bin/bash

# MySQL Installation Script
echo "========================================="
echo "Installing MySQL..."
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
        sudo apt-get install -y mysql-server mysql-client
        ;;
    centos|rhel|fedora)
        echo "Detected RedHat/CentOS/Fedora system"
        sudo yum install -y mysql-server mysql
        sudo systemctl start mysqld
        ;;
    *)
        echo "Unsupported OS: $OS"
        exit 1
        ;;
esac

# Check if MySQL service is available
if command -v systemctl &> /dev/null; then
    sudo systemctl enable mysql || sudo systemctl enable mysqld
    sudo systemctl start mysql || sudo systemctl start mysqld
    echo "MySQL service enabled and started"
fi

echo "MySQL installation completed!"
echo "========================================="
