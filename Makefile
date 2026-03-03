COMPOSE = docker compose -f docker/docker-compose.yml

API_PORT  ?= 8080
LSP_PORT  ?= 2087
API_KEY   ?=
LOG_LEVEL ?= INFO

export API_PORT LSP_PORT API_KEY LOG_LEVEL

.DEFAULT_GOAL := help

.PHONY: help build rebuild up down restart logs shell clean

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'

build: ## Build Docker image
	$(COMPOSE) build

rebuild: ## Build Docker image (no cache)
	$(COMPOSE) build --no-cache

up: ## Start services (detached)
	$(COMPOSE) up -d

down: ## Stop services
	$(COMPOSE) down

restart: ## Restart services
	$(COMPOSE) restart

logs: ## Tail service logs
	$(COMPOSE) logs -f

shell: ## Open a shell in the running container
	$(COMPOSE) exec webdsl /bin/bash

clean: ## Stop services and remove images + volumes
	$(COMPOSE) down --rmi all --volumes
