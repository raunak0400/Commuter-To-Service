# Makefile for C2S Project

.PHONY: help build up down restart logs shell migrate makemigrations superuser test clean backup restore

# Default target
.DEFAULT_GOAL := help

# Variables
DOCKER_COMPOSE = docker-compose
DJANGO_CONTAINER = c2s
POSTGRES_CONTAINER = postgres

# Colors for output
BLUE := \033[0;34m
GREEN := \033[0;32m
YELLOW := \033[0;33m
RED := \033[0;31m
NC := \033[0m # No Color

## Help
help: ## Show this help message
	@echo '$(BLUE)C2S Project - Available Commands:$(NC)'
	@echo ''
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "$(GREEN)%-20s$(NC) %s\n", $$1, $$2}'

## Docker Operations
build: ## Build all Docker containers
	@echo '$(BLUE)Building Docker containers...$(NC)'
	$(DOCKER_COMPOSE) build

up: ## Start all services
	@echo '$(BLUE)Starting all services...$(NC)'
	$(DOCKER_COMPOSE) up -d
	@echo '$(GREEN)Services started successfully!$(NC)'

down: ## Stop all services
	@echo '$(YELLOW)Stopping all services...$(NC)'
	$(DOCKER_COMPOSE) down
	@echo '$(GREEN)Services stopped successfully!$(NC)'

restart: ## Restart all services
	@echo '$(YELLOW)Restarting all services...$(NC)'
	$(DOCKER_COMPOSE) restart
	@echo '$(GREEN)Services restarted successfully!$(NC)'

ps: ## Show running containers
	@$(DOCKER_COMPOSE) ps

## Logs
logs: ## Show logs for all services
	$(DOCKER_COMPOSE) logs -f

logs-django: ## Show Django logs
	$(DOCKER_COMPOSE) logs -f $(DJANGO_CONTAINER)

logs-nginx: ## Show Nginx logs
	$(DOCKER_COMPOSE) logs -f nginx

logs-postgres: ## Show PostgreSQL logs
	$(DOCKER_COMPOSE) logs -f $(POSTGRES_CONTAINER)

## Development
shell: ## Open Django shell
	$(DOCKER_COMPOSE) exec $(DJANGO_CONTAINER) python manage.py shell

bash: ## Open bash in Django container
	$(DOCKER_COMPOSE) exec $(DJANGO_CONTAINER) bash

## Database Operations
migrate: ## Run database migrations
	@echo '$(BLUE)Running migrations...$(NC)'
	$(DOCKER_COMPOSE) exec $(DJANGO_CONTAINER) python manage.py migrate
	@echo '$(GREEN)Migrations completed!$(NC)'

makemigrations: ## Create new migrations
	@echo '$(BLUE)Creating migrations...$(NC)'
	$(DOCKER_COMPOSE) exec $(DJANGO_CONTAINER) python manage.py makemigrations
	@echo '$(GREEN)Migrations created!$(NC)'

superuser: ## Create Django superuser
	@echo '$(BLUE)Creating superuser...$(NC)'
	$(DOCKER_COMPOSE) exec $(DJANGO_CONTAINER) python manage.py createsuperuser

dbshell: ## Open database shell
	$(DOCKER_COMPOSE) exec $(DJANGO_CONTAINER) python manage.py dbshell

## Testing
test: ## Run tests
	@echo '$(BLUE)Running tests...$(NC)'
	$(DOCKER_COMPOSE) exec $(DJANGO_CONTAINER) python manage.py test
	@echo '$(GREEN)Tests completed!$(NC)'

test-app: ## Run tests for specific app (usage: make test-app app=cab_services)
	@echo '$(BLUE)Running tests for $(app)...$(NC)'
	$(DOCKER_COMPOSE) exec $(DJANGO_CONTAINER) python manage.py test $(app)

coverage: ## Run tests with coverage
	@echo '$(BLUE)Running tests with coverage...$(NC)'
	$(DOCKER_COMPOSE) exec $(DJANGO_CONTAINER) coverage run --source='.' manage.py test
	$(DOCKER_COMPOSE) exec $(DJANGO_CONTAINER) coverage report

## Backup & Restore
backup: ## Backup PostgreSQL database
	@echo '$(BLUE)Creating database backup...$(NC)'
	@mkdir -p backups
	$(DOCKER_COMPOSE) exec -T $(POSTGRES_CONTAINER) pg_dump -U postgres c2s_db > backups/backup_$(shell date +%Y%m%d_%H%M%S).sql
	@echo '$(GREEN)Backup created in backups/ directory!$(NC)'

restore: ## Restore database from backup (usage: make restore file=backup.sql)
	@echo '$(YELLOW)Restoring database from $(file)...$(NC)'
	@cat $(file) | $(DOCKER_COMPOSE) exec -T $(POSTGRES_CONTAINER) psql -U postgres c2s_db
	@echo '$(GREEN)Database restored!$(NC)'

## Cleanup
clean: ## Remove all containers, volumes, and images
	@echo '$(RED)WARNING: This will remove all containers, volumes, and images!$(NC)'
	@read -p "Are you sure? [y/N] " -n 1 -r; \
	echo; \
	if [[ $$REPLY =~ ^[Yy]$$ ]]; then \
		$(DOCKER_COMPOSE) down -v; \
		docker system prune -af; \
		echo '$(GREEN)Cleanup completed!$(NC)'; \
	fi

clean-cache: ## Clear Django and Python cache
	@echo '$(BLUE)Cleaning cache...$(NC)'
	find . -type d -name __pycache__ -exec rm -r {} + 2>/dev/null || true
	find . -type f -name '*.pyc' -delete
	@echo '$(GREEN)Cache cleaned!$(NC)'

## Installation
install: build up migrate superuser ## Complete installation setup
	@echo '$(GREEN)Installation completed! Access the app at http://localhost$(NC)'

## Code Quality
lint: ## Run linting checks
	@echo '$(BLUE)Running linting checks...$(NC)'
	$(DOCKER_COMPOSE) exec $(DJANGO_CONTAINER) flake8 . || true

format: ## Format code with black
	@echo '$(BLUE)Formatting code...$(NC)'
	$(DOCKER_COMPOSE) exec $(DJANGO_CONTAINER) black . || true

## Static Files
collectstatic: ## Collect static files
	@echo '$(BLUE)Collecting static files...$(NC)'
	$(DOCKER_COMPOSE) exec $(DJANGO_CONTAINER) python manage.py collectstatic --noinput
	@echo '$(GREEN)Static files collected!$(NC)'

## Production
prod-build: ## Build for production
	@echo '$(BLUE)Building for production...$(NC)'
	$(DOCKER_COMPOSE) -f docker-compose.yml -f docker-compose.prod.yml build

prod-up: ## Start production services
	@echo '$(BLUE)Starting production services...$(NC)'
	$(DOCKER_COMPOSE) -f docker-compose.yml -f docker-compose.prod.yml up -d
	@echo '$(GREEN)Production services started!$(NC)'

prod-down: ## Stop production services
	$(DOCKER_COMPOSE) -f docker-compose.yml -f docker-compose.prod.yml down

## Monitoring
status: ## Check service status
	@echo '$(BLUE)Service Status:$(NC)'
	@$(DOCKER_COMPOSE) ps

health: ## Check health of services
	@echo '$(BLUE)Checking service health...$(NC)'
	@docker inspect --format='{{.State.Health.Status}}' C2S-Django || echo "No health check configured"
	@docker inspect --format='{{.State.Health.Status}}' C2S-PostgresDB || echo "No health check configured"
	@docker inspect --format='{{.State.Health.Status}}' C2S-redis || echo "No health check configured"

stats: ## Show Docker stats
	docker stats --no-stream

## Quick Commands
quick-restart: down up migrate ## Quick restart with migrations
	@echo '$(GREEN)Quick restart completed!$(NC)'

dev: ## Start development environment
	@echo '$(BLUE)Starting development environment...$(NC)'
	$(DOCKER_COMPOSE) up

rebuild: down build up migrate ## Rebuild everything
	@echo '$(GREEN)Rebuild completed!$(NC)'
