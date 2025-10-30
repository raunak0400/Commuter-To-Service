# Docker Documentation for C2S

This document provides comprehensive information about the Docker setup for the C2S (Commuter to School) project.

## Table of Contents

1. [Architecture Overview](#architecture-overview)
2. [Docker Services](#docker-services)
3. [Docker Compose Configuration](#docker-compose-configuration)
4. [Networking](#networking)
5. [Volumes and Persistence](#volumes-and-persistence)
6. [Environment Variables](#environment-variables)
7. [Docker Commands Reference](#docker-commands-reference)
8. [Dockerfile Details](#dockerfile-details)
9. [Development vs Production](#development-vs-production)
10. [Troubleshooting](#troubleshooting)

## Architecture Overview

The C2S application uses a microservices architecture with four main services:

```
┌─────────────────────────────────────────────────────────┐
│                      Docker Host                         │
│                                                          │
│  ┌──────────────┐                                       │
│  │    Nginx     │ ◄── HTTP :80                          │
│  │  (Port 80)   │                                       │
│  └──────┬───────┘                                       │
│         │                                                │
│         ▼                                                │
│  ┌──────────────┐      ┌──────────────┐                │
│  │   Django     │      │    Redis     │                │
│  │  (Port 8000) │◄────►│  (Port 6379) │                │
│  └──────┬───────┘      └──────────────┘                │
│         │                                                │
│         ▼                                                │
│  ┌──────────────┐                                       │
│  │  PostgreSQL  │                                       │
│  │  (Port 5432) │                                       │
│  └──────────────┘                                       │
│                                                          │
└─────────────────────────────────────────────────────────┘
```

## Docker Services

### 1. Nginx Service

**Container Name**: `C2S-Nginx`

**Purpose**: Reverse proxy and web server

**Configuration**:
- Base Image: `nginx:latest`
- Build Context: `./nginx`
- Exposed Port: `80:80`
- Volume: `./nginx/nginx.conf:/etc/nginx/nginx.conf`

**Features**:
- Reverse proxy to Django backend
- Security headers (HSTS, X-Frame-Options, etc.)
- Gzip compression
- Load balancing
- Static file serving

### 2. Django Service

**Container Name**: `C2S-Django`

**Purpose**: Application backend and API

**Configuration**:
- Base Image: `python:3.x`
- Build Context: `.` with Dockerfile: `django/Dockerfile`
- Internal Port: `8000`
- Volume: `./django:/app/django`
- Dependencies: postgres, redis

**Features**:
- Django REST Framework API
- WebSocket support (Django Channels)
- ASGI server (Uvicorn)
- Auto-reload in development

**Entrypoint**: `/django/entrypoint.sh`
- Creates migrations
- Runs migrations
- Starts Uvicorn server

### 3. PostgreSQL Service

**Container Name**: `C2S-PostgresDB`

**Purpose**: Primary database

**Configuration**:
- Base Image: `postgres:14`
- Build Context: `./postgres`
- Internal Port: `5432`
- Volumes:
  - `postgres_data:/var/lib/postgresql/data/` (persistent storage)
  - `./postgres/dumps20.sql:/docker-entrypoint-initdb.d/init/dumps20.sql`

**Features**:
- Automatic initialization with SQL dumps
- Persistent data storage
- UTF-8 encoding
- Automated backups (via db_backup.sh)

### 4. Redis Service

**Container Name**: `C2S-redis`

**Purpose**: Caching and session management

**Configuration**:
- Base Image: `redis:latest`
- Command: `redis-server`
- Port: `6379:6379`
- Volume: `./redis-data:/data`

**Features**:
- Session storage
- Cache backend for Django
- WebSocket channel layer support
- Persistent data with RDB snapshots

## Docker Compose Configuration

### File: `docker-compose.yml`

```yaml
version: "3.9"

services:
  # Services defined above
  
volumes:
  postgres_data:  # Named volume for PostgreSQL data

networks:
  backend:
    driver: bridge  # Bridge network for inter-service communication
```

### Service Dependencies

```
nginx → c2s → postgres
         ↓
       redis
```

- Nginx depends on: c2s, postgres, redis
- Django (c2s) depends on: postgres, redis
- PostgreSQL and Redis have no dependencies

### Restart Policies

All services use `restart: always` to ensure high availability.

## Networking

### Backend Network

**Name**: `backend`
**Driver**: `bridge`

All services are connected to the same bridge network, allowing:
- Service discovery by name
- Isolated internal communication
- Security through network isolation

**Service DNS Names**:
- `postgres` - PostgreSQL database
- `redis` - Redis cache
- `c2s` - Django application
- `nginx` - Web server

### Port Mapping

**External → Internal**:
- `80 → 80` (Nginx only)

**Internal Only**:
- `8000` (Django)
- `5432` (PostgreSQL)
- `6379` (Redis)

## Volumes and Persistence

### Named Volumes

#### postgres_data
- **Type**: Named volume
- **Mount**: `/var/lib/postgresql/data/`
- **Purpose**: Persistent database storage
- **Lifecycle**: Survives container restarts and removals

### Bind Mounts

#### Django Application
```yaml
./django:/app/django
```
- Enables hot-reload during development
- Source code mounted directly

#### Nginx Configuration
```yaml
./nginx/nginx.conf:/etc/nginx/nginx.conf
```
- Custom Nginx configuration
- Changes require container restart

#### PostgreSQL Initialization
```yaml
./postgres/dumps20.sql:/docker-entrypoint-initdb.d/init/dumps20.sql
```
- Automatic database initialization
- Runs only on first container creation

#### Redis Data
```yaml
./redis-data:/data
```
- Persistent cache and session data
- RDB snapshot storage

## Environment Variables

### Required Variables

**Django Service**:
```env
SECRET_KEY=your-secret-key
DEBUG=True/False
DB_HOST=postgres
DB_PORT=5432
DB_NAME=c2s_db
DB_USER=postgres
DB_PASSWORD=secure-password
```

**PostgreSQL Service**:
```env
POSTGRES_DB=c2s_db
POSTGRES_USER=postgres
POSTGRES_PASSWORD=secure-password
```

### Environment File

Variables are loaded from `.env` file using:
```yaml
env_file:
  - .env
```

## Docker Commands Reference

### Basic Operations

#### Start Services
```bash
# Start all services
docker-compose up -d

# Start specific service
docker-compose up -d c2s

# Start with build
docker-compose up -d --build

# Start and view logs
docker-compose up
```

#### Stop Services
```bash
# Stop all services
docker-compose stop

# Stop specific service
docker-compose stop c2s

# Stop and remove containers
docker-compose down

# Stop and remove volumes (CAUTION: Deletes data!)
docker-compose down -v
```

#### View Status
```bash
# List running containers
docker-compose ps

# View resource usage
docker stats

# View service logs
docker-compose logs
docker-compose logs -f  # Follow logs
docker-compose logs -f c2s  # Follow specific service
docker-compose logs --tail=100 c2s  # Last 100 lines
```

### Build Operations

```bash
# Build all services
docker-compose build

# Build specific service
docker-compose build c2s

# Build without cache
docker-compose build --no-cache

# Pull latest images
docker-compose pull
```

### Execute Commands

```bash
# Execute command in running container
docker-compose exec c2s python manage.py migrate

# Open bash shell
docker-compose exec c2s bash

# Run as root
docker-compose exec -u root c2s bash

# Execute in new container
docker-compose run c2s python manage.py createsuperuser
```

### Database Operations

```bash
# Run migrations
docker-compose exec c2s python manage.py migrate

# Create migrations
docker-compose exec c2s python manage.py makemigrations

# Create superuser
docker-compose exec c2s python manage.py createsuperuser

# Django shell
docker-compose exec c2s python manage.py shell

# Database backup
docker-compose exec postgres pg_dump -U postgres c2s_db > backup.sql

# Database restore
cat backup.sql | docker-compose exec -T postgres psql -U postgres c2s_db
```

### Maintenance

```bash
# View logs
docker-compose logs --tail=100 -f

# Restart service
docker-compose restart c2s

# Remove unused images
docker image prune

# Remove unused volumes
docker volume prune

# Clean up system
docker system prune -a
```

## Dockerfile Details

### Django Dockerfile

Located: `django/Dockerfile`

```dockerfile
FROM python:3.x

# Set working directory
WORKDIR /app

# Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application
COPY . .

# Set executable permissions
RUN chmod +x entrypoint.sh

# Expose port
EXPOSE 8000

# Run entrypoint
CMD ["./entrypoint.sh"]
```

**Build Process**:
1. Pull Python base image
2. Install system dependencies
3. Install Python packages
4. Copy application code
5. Set permissions
6. Define entrypoint

### Nginx Dockerfile

Located: `nginx/Dockerfile`

```dockerfile
FROM nginx:latest

# Copy custom configuration
COPY nginx.conf /etc/nginx/nginx.conf

# Expose port
EXPOSE 80

# Default command (from base image)
```

### PostgreSQL Dockerfile

Located: `postgres/Dockerfile`

```dockerfile
FROM postgres:14

# Copy initialization scripts
COPY dumps20.sql /docker-entrypoint-initdb.d/init/
COPY db_backup.sh /postgres/

# Set permissions
RUN chmod +x /postgres/db_backup.sh
```

## Development vs Production

### Development Configuration

```yaml
# docker-compose.yml (Development)
services:
  c2s:
    environment:
      - DEBUG=True
    volumes:
      - ./django:/app/django  # Hot reload
    command: uvicorn c2s.asgi:application --reload --host 0.0.0.0
```

**Features**:
- Debug mode enabled
- Hot reload on code changes
- Detailed error messages
- Source code mounted as volume

### Production Configuration

```yaml
# docker-compose.prod.yml (Production)
services:
  c2s:
    environment:
      - DEBUG=False
    # No volume mount
    command: gunicorn c2s.wsgi:application --bind 0.0.0.0:8000
    
  nginx:
    ports:
      - "80:80"
      - "443:443"
    volumes:
      - ./ssl:/etc/nginx/ssl  # SSL certificates
```

**Features**:
- Debug mode disabled
- Production-ready WSGI server (Gunicorn)
- SSL/TLS support
- No hot reload
- Optimized for performance

### Using Production Config

```bash
# Use production compose file
docker-compose -f docker-compose.prod.yml up -d

# Or both files
docker-compose -f docker-compose.yml -f docker-compose.prod.yml up -d
```

## Troubleshooting

### Container Won't Start

```bash
# Check logs
docker-compose logs c2s

# Check if port is in use
sudo lsof -i :80
sudo lsof -i :8000

# Restart service
docker-compose restart c2s

# Rebuild
docker-compose up -d --build c2s
```

### Database Connection Issues

```bash
# Check if PostgreSQL is running
docker-compose ps postgres

# Check logs
docker-compose logs postgres

# Verify environment variables
docker-compose exec c2s env | grep DB_

# Test connection
docker-compose exec c2s python manage.py dbshell
```

### Permission Issues

```bash
# Fix file ownership
sudo chown -R $USER:$USER .

# Fix script permissions
chmod +x django/entrypoint.sh
chmod +x postgres/db_backup.sh
```

### Out of Disk Space

```bash
# Check disk usage
docker system df

# Clean up
docker system prune -a
docker volume prune
```

### Network Issues

```bash
# Inspect network
docker network inspect c2s_backend

# Recreate network
docker-compose down
docker network rm c2s_backend
docker-compose up -d
```

## Best Practices

1. **Always use `.env` file** for sensitive data
2. **Regular backups** of database and volumes
3. **Monitor logs** for errors and warnings
4. **Keep images updated** regularly
5. **Use volumes** for persistent data
6. **Implement health checks** in production
7. **Use secrets management** for production
8. **Limit resource usage** with Docker constraints
9. **Implement logging** aggregation
10. **Regular security updates** for base images

## Additional Resources

- [Docker Documentation](https://docs.docker.com/)
- [Docker Compose Reference](https://docs.docker.com/compose/compose-file/)
- [Best Practices for Dockerfiles](https://docs.docker.com/develop/dev-best-practices/)

---

For more information, see the [main README](README.md) or visit the [GitHub repository](https://github.com/WYV-2022/C2S_docker).
