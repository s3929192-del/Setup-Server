# Setup-Server

A flexible environment setup tool for installing and configuring development services on Linux systems.

## Overview

This repository provides automated installation scripts for common development tools and services. You can easily select which services to install through an interactive menu or run individual installation scripts.

## Supported Services

- **MySQL** - Open-source relational database
- **PostgreSQL** - Advanced open-source relational database
- **Python** - Python 3 with pip and venv
- **Docker** - Container platform with Docker Compose
- **Jenkins** - Automation server for CI/CD
- **Node.js** - JavaScript runtime (LTS version)
- **Git** - Version control system

## Supported Operating Systems

- Ubuntu/Debian
- CentOS/RHEL/Fedora

## Usage

### Interactive Mode (Recommended)

Run the main setup script to use the interactive menu:

```bash
./setup.sh
```

You'll be presented with a menu to select which services to install:

```
Available Services:
  1) MySQL
  2) PostgreSQL
  3) Python
  4) Docker
  5) Jenkins
  6) Node.js
  7) Git
  8) All services
  0) Exit
```

### Individual Service Installation

You can also run individual service scripts directly:

```bash
# Install MySQL only
./services/mysql.sh

# Install Python only
./services/python.sh

# Install Docker only
./services/docker.sh
```

### Install Multiple Specific Services

You can install multiple services in one command:

```bash
# Install MySQL and Python
./services/mysql.sh && ./services/python.sh

# Install Docker and Node.js
./services/docker.sh && ./services/nodejs.sh
```

## Installation

1. Clone this repository:
   ```bash
   git clone https://github.com/s3929192-del/Setup-Server.git
   cd Setup-Server
   ```

2. Make the scripts executable (if not already):
   ```bash
   chmod +x setup.sh services/*.sh
   ```

3. Run the setup script:
   ```bash
   ./setup.sh
   ```

## Requirements

- Linux-based operating system (Ubuntu, Debian, CentOS, RHEL, or Fedora)
- sudo privileges
- Internet connection

## Service Details

### MySQL
Installs MySQL server and client with automatic service startup configuration.

### PostgreSQL
Installs PostgreSQL database server with contrib packages.

### Python
Installs Python 3, pip package manager, and venv for virtual environments.

### Docker
Installs Docker Engine, Docker CLI, containerd, and Docker Compose plugin. Adds the current user to the docker group.

### Jenkins
Installs Jenkins automation server along with required Java runtime. Provides initial admin password upon completion.

### Node.js
Installs Node.js LTS (version 20) with npm package manager using NodeSource repository.

### Git
Installs Git version control system.

## Notes

- Some services (like Docker) may require you to log out and log back in for group permissions to take effect
- Jenkins installation includes Java as a dependency
- Initial passwords and configuration details are displayed after installation
- All scripts detect your OS automatically and use the appropriate package manager

## Troubleshooting

If an installation fails:
1. Check your internet connection
2. Ensure you have sudo privileges
3. Review the error messages in the output
4. Try running the individual service script directly for more detailed error information

## Contributing

Feel free to add more service scripts following the existing pattern in the `services/` directory.

## License

This project is open source and available for use in development environments.