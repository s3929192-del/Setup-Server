# Setup-Server

An Ansible-based environment setup tool for installing and configuring development services on Linux systems.

## Overview

This repository provides automated Ansible playbooks and roles for common development tools and services. You can easily select which services to install using flexible playbook options.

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

## Prerequisites

1. Ansible installed on your system:
   ```bash
   # Ubuntu/Debian
   sudo apt update
   sudo apt install ansible
   
   # CentOS/RHEL
   sudo yum install ansible
   
   # macOS
   brew install ansible
   ```

2. sudo privileges on the target machine

## Usage

### Install All Services

```bash
ansible-playbook setup-all.yml
```

### Install Specific Services

Use the custom playbook to install only the services you need:

```bash
# Install MySQL and Python only
ansible-playbook setup-custom.yml --extra-vars "services=mysql,python"

# Install Docker and Node.js
ansible-playbook setup-custom.yml --extra-vars "services=docker,nodejs"

# Install Git only
ansible-playbook setup-custom.yml --extra-vars "services=git"
```

### Install Individual Services

Run individual playbooks for specific services:

```bash
# Install MySQL only
ansible-playbook setup-mysql.yml

# Install Python only
ansible-playbook setup-python.yml

# Install Docker only
ansible-playbook setup-docker.yml

# Install Jenkins only
ansible-playbook setup-jenkins.yml

# Install Node.js only
ansible-playbook setup-nodejs.yml

# Install PostgreSQL only
ansible-playbook setup-postgresql.yml

# Install Git only
ansible-playbook setup-git.yml
```

## Installation

1. Clone this repository:
   ```bash
   git clone https://github.com/s3929192-del/Setup-Server.git
   cd Setup-Server
   ```

2. Run the desired playbook:
   ```bash
   ansible-playbook setup-all.yml
   ```

## Project Structure

```
Setup-Server/
├── ansible.cfg              # Ansible configuration
├── inventory                # Inventory file (localhost)
├── setup-all.yml           # Install all services
├── setup-custom.yml        # Install selected services
├── setup-mysql.yml         # Install MySQL only
├── setup-postgresql.yml    # Install PostgreSQL only
├── setup-python.yml        # Install Python only
├── setup-docker.yml        # Install Docker only
├── setup-jenkins.yml       # Install Jenkins only
├── setup-nodejs.yml        # Install Node.js only
├── setup-git.yml           # Install Git only
└── roles/                  # Ansible roles
    ├── mysql/
    │   └── tasks/main.yml
    ├── postgresql/
    │   └── tasks/main.yml
    ├── python/
    │   └── tasks/main.yml
    ├── docker/
    │   └── tasks/main.yml
    ├── jenkins/
    │   └── tasks/main.yml
    ├── nodejs/
    │   └── tasks/main.yml
    └── git/
        └── tasks/main.yml
```

## Service Details

### MySQL
Installs MySQL server and client with automatic service startup configuration.

### PostgreSQL
Installs PostgreSQL database server with contrib packages and initializes the database.

### Python
Installs Python 3, pip package manager, and venv for virtual environments.

### Docker
Installs Docker Engine, Docker CLI, containerd, and Docker Compose plugin. Adds the current user to the docker group.

### Jenkins
Installs Jenkins automation server along with required Java runtime. Displays initial admin password upon completion.

### Node.js
Installs Node.js LTS (version 20) with npm package manager using NodeSource repository.

### Git
Installs Git version control system.

## Notes

- All playbooks run on localhost by default
- Some services (like Docker) may require you to log out and log back in for group permissions to take effect
- Jenkins installation includes Java as a dependency
- Initial passwords and configuration details are displayed after installation
- Ansible automatically detects your OS and uses the appropriate package manager

## Ansible Advantages

- **Idempotent**: Can be run multiple times safely
- **Declarative**: Describes the desired state, not the steps
- **Extensible**: Easy to add new services by creating new roles
- **Cross-platform**: Automatically handles different Linux distributions
- **Version Control Friendly**: YAML files are easy to track and review

## Troubleshooting

If an installation fails:
1. Check your internet connection
2. Ensure you have sudo privileges
3. Verify Ansible is installed: `ansible --version`
4. Review the error messages in the output
5. Run with verbose mode for more details: `ansible-playbook setup-all.yml -v`

## Adding New Services

To add a new service:
1. Create a new role directory: `roles/servicename/tasks/`
2. Create `main.yml` with installation tasks
3. Create a playbook: `setup-servicename.yml`
4. Add the service to `setup-all.yml` and `setup-custom.yml`

## Contributing

Feel free to add more service roles following the existing pattern in the `roles/` directory.

## License

This project is open source and available for use in development environments.