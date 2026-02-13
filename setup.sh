#!/bin/bash

# Main Setup Script for Development Environment
# This script allows you to select and install various services

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SERVICES_DIR="$SCRIPT_DIR/services"

# Color codes for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BLUE}=========================================${NC}"
echo -e "${BLUE}  Development Environment Setup${NC}"
echo -e "${BLUE}=========================================${NC}"
echo ""

# Check if running with sudo/root
if [ "$EUID" -eq 0 ]; then 
    echo -e "${YELLOW}Warning: Running as root. Some commands will not use sudo.${NC}"
    echo ""
fi

# Function to display available services
display_services() {
    echo -e "${GREEN}Available Services:${NC}"
    echo "  1) MySQL"
    echo "  2) PostgreSQL"
    echo "  3) Python"
    echo "  4) Docker"
    echo "  5) Jenkins"
    echo "  6) Node.js"
    echo "  7) Git"
    echo "  8) All services"
    echo "  0) Exit"
    echo ""
}

# Function to install a service
install_service() {
    local service=$1
    local script_path="$SERVICES_DIR/${service}.sh"
    
    if [ -f "$script_path" ]; then
        echo -e "${BLUE}Starting installation of ${service}...${NC}"
        chmod +x "$script_path"
        bash "$script_path"
        
        if [ $? -eq 0 ]; then
            echo -e "${GREEN}✓ ${service} installation completed successfully${NC}"
            echo ""
            return 0
        else
            echo -e "${RED}✗ ${service} installation failed${NC}"
            echo ""
            return 1
        fi
    else
        echo -e "${RED}Error: Service script not found: $script_path${NC}"
        return 1
    fi
}

# Function to install all services
install_all() {
    local services=("mysql" "postgresql" "python" "docker" "jenkins" "nodejs" "git")
    local failed=()
    
    for service in "${services[@]}"; do
        install_service "$service"
        if [ $? -ne 0 ]; then
            failed+=("$service")
        fi
    done
    
    echo -e "${BLUE}=========================================${NC}"
    echo -e "${BLUE}Installation Summary${NC}"
    echo -e "${BLUE}=========================================${NC}"
    
    if [ ${#failed[@]} -eq 0 ]; then
        echo -e "${GREEN}All services installed successfully!${NC}"
    else
        echo -e "${YELLOW}Some services failed to install:${NC}"
        for service in "${failed[@]}"; do
            echo -e "  ${RED}✗ ${service}${NC}"
        done
    fi
}

# Main menu loop
while true; do
    display_services
    read -p "Select a service to install (0-8): " choice
    echo ""
    
    case $choice in
        1)
            install_service "mysql"
            ;;
        2)
            install_service "postgresql"
            ;;
        3)
            install_service "python"
            ;;
        4)
            install_service "docker"
            ;;
        5)
            install_service "jenkins"
            ;;
        6)
            install_service "nodejs"
            ;;
        7)
            install_service "git"
            ;;
        8)
            read -p "This will install all services. Continue? (y/n): " confirm
            if [[ $confirm == [yY] || $confirm == [yY][eE][sS] ]]; then
                install_all
            fi
            ;;
        0)
            echo -e "${GREEN}Exiting setup. Goodbye!${NC}"
            exit 0
            ;;
        *)
            echo -e "${RED}Invalid option. Please try again.${NC}"
            echo ""
            ;;
    esac
    
    read -p "Press Enter to continue..."
    echo ""
done
