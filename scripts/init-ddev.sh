#!/usr/bin/env bash

# Exit on error, undefined variables, and pipe failures
set -euo pipefail

# load env as exported variables
if [ -f .env ]; then
  set -a
  # shellcheck disable=SC1091
  source .env
  set +a
else
  echo ".env not found - copying from .env.example and using defaults"
  cp .env.example .env
  set -a
  source .env
  set +a
fi

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Helper functions
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1" >&2
}

# Script execution
log_info "Initializing DDEV TYPO3 project..."

# Initialize DDEV project
log_info "Configuring DDEV..."
ddev config --php-version 8.4 --docroot public --project-type typo3

log_info "Starting DDEV..."
ddev start

log_info "Installing dependencies..."
ddev composer install --no-interaction --prefer-dist --optimize-autoloader

# Run TYPO3 setup
log_info "Setting up TYPO3..."
# Clean up existing database
ddev mysql -e "DROP DATABASE IF EXISTS db; CREATE DATABASE db;"

# Run TYPO3 setup
ddev exec -- vendor/bin/typo3 setup \
    --driver="${TYPO3_DB_DRIVER}" \
    --host="${TYPO3_DB_HOST}" \
    --server-type="apache" \
    --port="${TYPO3_DB_PORT}" \
    --dbname="${TYPO3_DB_DBNAME}" \
    --username="${TYPO3_DB_USER}" \
    --password="${TYPO3_DB_PASSWORD}" \
    --admin-username="${ADMIN_USER}" \
    --admin-user-password="${ADMIN_PASSWORD}" \
    --admin-email="${ADMIN_EMAIL}" \
    --project-name="${PROJECT_NAME}" \
    --create-site="${APP_URL}" \
    --no-interaction \
    --force

# Configure trusted hosts pattern
log_info "Configuring trusted hosts..."
ddev exec -- vendor/bin/typo3 configuration:set SYS/trustedHostsPattern '.*\.ddev\.site'

# Clear TYPO3 cache
log_info "Clearing TYPO3 cache..."
ddev exec -- vendor/bin/typo3 cache:flush

log_success "TYPO3 setup completed successfully!"
log_info "Launching TYPO3 backend..."
ddev launch /typo3
