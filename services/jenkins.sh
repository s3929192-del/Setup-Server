#!/bin/bash

# Jenkins Installation Script
echo "========================================="
echo "Installing Jenkins..."
echo "========================================="

if [ -f /etc/os-release ]; then
    . /etc/os-release
    OS=$ID
else
    echo "Cannot detect OS"
    exit 1
fi

# Jenkins requires Java
echo "Installing Java (required for Jenkins)..."
case $OS in
    ubuntu|debian)
        echo "Detected Debian/Ubuntu system"
        sudo apt-get update
        sudo apt-get install -y openjdk-11-jdk
        
        # Add Jenkins repository
        curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key | sudo tee \
            /usr/share/keyrings/jenkins-keyring.asc > /dev/null
        echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] \
            https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
            /etc/apt/sources.list.d/jenkins.list > /dev/null
        
        sudo apt-get update
        sudo apt-get install -y jenkins
        ;;
    centos|rhel|fedora)
        echo "Detected RedHat/CentOS/Fedora system"
        sudo yum install -y java-11-openjdk
        
        # Add Jenkins repository
        sudo wget -O /etc/yum.repos.d/jenkins.repo https://pkg.jenkins.io/redhat-stable/jenkins.repo
        sudo rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key
        
        sudo yum install -y jenkins
        ;;
    *)
        echo "Unsupported OS: $OS"
        exit 1
        ;;
esac

# Start and enable Jenkins
sudo systemctl start jenkins
sudo systemctl enable jenkins

# Get initial admin password
echo ""
echo "Jenkins installation completed!"
echo "Jenkins is starting up... This may take a minute."
echo "Access Jenkins at: http://localhost:8080"
echo ""
echo "Initial admin password (wait for Jenkins to start):"
sleep 10
sudo cat /var/lib/jenkins/secrets/initialAdminPassword 2>/dev/null || echo "Password file not yet available. Try: sudo cat /var/lib/jenkins/secrets/initialAdminPassword"
echo "========================================="
