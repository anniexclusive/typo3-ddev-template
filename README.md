# TYPO3 DDEV Template

A ready-to-use TYPO3 v13 development environment using DDEV. This template provides a standardized setup for TYPO3 projects with automated initialization and configuration.

## Author
Anne Iheanacho

## Requirements
- Docker (Latest version recommended)
- DDEV (https://ddev.readthedocs.io)
- Git
- mkcert (for HTTPS support)
  ```bash
  # macOS with Homebrew
  brew install mkcert
  mkcert -install

  # Windows with Chocolatey
  choco install mkcert
  mkcert -install
  ```

## Quick Start
```bash
git clone <repository-url> mysite
cd mysite
make init
```

The `make init` command will:
1. Copy default environment settings from `.env.example`
2. Start DDEV containers
3. Install composer dependencies
4. Set up TYPO3 with database configuration
5. Configure trusted hosts and base setup

## Project Structure
- `public/` - Web root directory
- `config/` - TYPO3 configuration
- `packages/` - Local extensions and site package
- `var/` - TYPO3 variable data (logs, cache, etc.)
- `.ddev/` - DDEV configuration

## Available Commands
```bash
# Project Setup
make init      # Initialize project (first time setup)
make install   # Install/update dependencies

# DDEV Control
make start     # Start DDEV containers
make stop      # Stop DDEV containers
make restart   # Restart DDEV containers

# Maintenance
make reset     # Reset environment (clean start)
make destroy   # Remove DDEV environment completely
```

## Access Information
### URLs
- Frontend: https://typo3-ddev-template.ddev.site
- Backend: https://typo3-ddev-template.ddev.site/typo3
- Mail Catcher: https://typo3-ddev-template.ddev.site:8026

### Default Credentials
- TYPO3 Admin:
  - Username: admin
  - Password: ChangeMe123!
- Database:
  - Host: db
  - Database: db
  - Username: db
  - Password: db

## Customization
Environment variables can be customized by editing the `.env` file. See `.env.example` for available options.
