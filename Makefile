# TYPO3 DDEV Project Makefile
# ======================

# Variables
SHELL := /bin/bash
.DEFAULT_GOAL := help

# Directories to clean
CLEAN_DIRS = var/* public/uploads vendor/* config/* .ddev/* typo3temp/* web/typo3conf/*

# Mark all targets as phony (no files to check)
.PHONY: help init start stop restart install update destroy reset clean

## Display this help message
help:
	@echo "TYPO3 DDEV Project Management"
	@echo "============================"
	@echo
	@echo "Usage: make [target]"
	@echo
	@echo "Targets:"
	@awk '/^[a-zA-Z\-_0-9]+:/ { \
		helpMessage = match(lastLine, /^## (.*)/); \
		if (helpMessage) { \
			helpCommand = substr($$1, 0, index($$1, ":")-1); \
			helpMessage = substr(lastLine, RSTART + 3, RLENGTH); \
			printf "  %-15s %s\n", helpCommand, helpMessage; \
		} \
	} \
	{ lastLine = $$0 }' $(MAKEFILE_LIST)

## Initialize the TYPO3 project with DDEV
init: check-env
	@echo "Initializing TYPO3 project..."
	chmod +x scripts/*.sh
	./scripts/init-ddev.sh

## Start DDEV containers
start:
	@echo "Starting DDEV..."
	ddev start

## Stop DDEV containers
stop:
	@echo "Stopping DDEV..."
	ddev stop

## Restart DDEV containers
restart: stop start
	@echo "DDEV containers restarted"

## Install composer dependencies
install:
	@echo "Installing dependencies..."
	ddev composer install

## Update composer dependencies
update:
	@echo "Updating dependencies..."
	ddev composer update

## Remove DDEV environment
destroy:
	@echo "Removing DDEV environment..."
	ddev delete --omit-snapshot -y

## Reset the entire project to a clean state
reset: destroy clean
	@echo "Project reset complete"

## Clean generated files and directories
clean:
	@echo "Cleaning project files..."
	rm -rf $(CLEAN_DIRS) || true

## Ensure .env file exists
check-env:
	@if [ ! -f .env ]; then \
		echo "Creating .env from .env.example..."; \
		cp .env.example .env; \
	fi
