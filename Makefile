# Docker Compose Deployment Script
# Run the full stack locally for development

.PHONY: help up down logs build clean restart

help:
	@echo "Employee Management Portal - Docker Compose Commands"
	@echo "======================================================"
	@echo "make up              - Start all services"
	@echo "make down            - Stop all services"
	@echo "make restart         - Restart all services"
	@echo "make build           - Build all images"
	@echo "make rebuild         - Rebuild all images"
	@echo "make logs            - View logs"
	@echo "make logs-backend    - View backend logs"
	@echo "make logs-frontend   - View frontend logs"
	@echo "make logs-mongodb    - View MongoDB logs"
	@echo "make clean           - Remove containers and volumes"
	@echo "make status          - Show container status"

up:
	docker-compose up -d
	@echo "✅ Services started!"
	@echo "🌐 Frontend: http://localhost:3001"
	@echo "🔌 Backend: http://localhost:3000"

down:
	docker-compose down
	@echo "✅ Services stopped!"

restart: down up

build:
	docker-compose build --no-cache

rebuild: clean build up

logs:
	docker-compose logs -f

logs-backend:
	docker-compose logs -f backend

logs-frontend:
	docker-compose logs -f frontend

logs-mongodb:
	docker-compose logs -f mongodb

clean:
	docker-compose down -v
	@echo "✅ All containers and volumes removed!"

status:
	docker-compose ps

shell-backend:
	docker-compose exec backend /bin/sh

shell-mongodb:
	docker-compose exec mongodb mongosh -u admin -p password123
