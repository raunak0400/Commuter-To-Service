# Installation Guide

This comprehensive guide will walk you through setting up the C2S (Commuter to School) application on your local machine or server.

## Table of Contents

1. [System Requirements](#system-requirements)
2. [Prerequisites Installation](#prerequisites-installation)
3. [Quick Start](#quick-start)
4. [Detailed Installation](#detailed-installation)
5. [Configuration](#configuration)
6. [Database Setup](#database-setup)
7. [Running the Application](#running-the-application)
8. [Troubleshooting](#troubleshooting)
9. [Production Deployment](#production-deployment)

## System Requirements

### Minimum Requirements
- **CPU**: 2 cores
- **RAM**: 4GB
- **Storage**: 10GB free space
- **OS**: Linux, macOS, or Windows 10/11 with WSL2

### Recommended Requirements
- **CPU**: 4+ cores
- **RAM**: 8GB+
- **Storage**: 20GB+ SSD
- **OS**: Ubuntu 20.04+ or similar Linux distribution

## Prerequisites Installation

### 1. Install Docker

#### Linux (Ubuntu/Debian)
```bash
# Update package index
sudo apt-get update

# Install required packages
sudo apt-get install -y \
    ca-certificates \
    curl \
    gnupg \
    lsb-release

# Add Docker's official GPG key
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

# Set up repository
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# Install Docker Engine
sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin

# Verify installation
docker --version
```

#### macOS
```bash
# Install via Homebrew
brew install --cask docker

# Or download from: https://www.docker.com/products/docker-desktop
```

#### Windows
1. Download Docker Desktop from: https://www.docker.com/products/docker-desktop
2. Enable WSL2 backend during installation
3. Restart your computer

### 2. Install Docker Compose

#### Linux
```bash
# Docker Compose is included with Docker Desktop
# For standalone installation:
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# Verify installation
docker-compose --version
```

#### macOS/Windows
Docker Compose is included with Docker Desktop.

### 3. Install Git

#### Linux (Ubuntu/Debian)
```bash
sudo apt-get install -y git
```

#### macOS
```bash
brew install git
```

#### Windows
Download from: https://git-scm.com/download/win

## Quick Start

For those who want to get up and running quickly:

```bash
# Clone repository
git clone https://github.com/WYV-2022/C2S_docker.git
cd C2S_docker

# Create environment file
cp .env.example .env

# Edit .env with your settings (important!)
nano .env  # or use your preferred editor

# Build and start services
docker-compose up -d

# Run migrations
docker-compose exec c2s python manage.py migrate

# Create admin user
docker-compose exec c2s python manage.py createsuperuser

# Access at http://localhost
```

## Detailed Installation

### Step 1: Clone the Repository

```bash
# Clone via HTTPS
git clone https://github.com/WYV-2022/C2S_docker.git

# Or via SSH (if configured)
git clone git@github.com:WYV-2022/C2S_docker.git

# Navigate to directory
cd C2S_docker

# Check current branch
git branch
```

### Step 2: Environment Configuration

#### Create .env File

```bash
# Copy example environment file
cp .env.example .env
```

#### Configure Environment Variables

Edit the `.env` file with your settings:

```bash
# Use your preferred text editor
nano .env
# or
vim .env
# or
code .env  # if using VS Code
```

**Essential Configuration:**

```env
# Django Secret Key (Generate a new one!)
SECRET_KEY=your-unique-secret-key-min-50-characters-long

# Debug Mode (False for production)
DEBUG=False

# Database Settings
DB_HOST=postgres
DB_PORT=5432
DB_NAME=c2s_db
DB_USER=postgres
DB_PASSWORD=YourSecurePasswordHere123!

# PostgreSQL Settings
POSTGRES_DB=c2s_db
POSTGRES_USER=postgres
POSTGRES_PASSWORD=YourSecurePasswordHere123!

# Redis Settings
REDIS_HOST=redis
REDIS_PORT=6379
```

**Generate a Secret Key:**

```bash
# Using Python
python -c "from django.core.management.utils import get_random_secret_key; print(get_random_secret_key())"

# Or using OpenSSL
openssl rand -base64 48
```

### Step 3: Build Docker Images

```bash
# Build all containers
docker-compose build

# This may take 5-10 minutes on first run
# Docker will:
# - Download base images
# - Install Python dependencies
# - Configure Nginx
# - Set up PostgreSQL
```

**Monitor build progress:**
```bash
docker-compose build --progress=plain
```

### Step 4: Start Services

```bash
# Start all services in detached mode
docker-compose up -d

# View logs
docker-compose logs -f

# Press Ctrl+C to stop viewing logs
```

**Verify all services are running:**
```bash
docker-compose ps
```

Expected output:
```
NAME                COMMAND                  STATUS              PORTS
C2S-Django         "/bin/sh -c ./entryp…"   Up                  
C2S-Nginx          "nginx -g 'daemon of…"   Up                  0.0.0.0:80->80/tcp
C2S-PostgresDB     "docker-entrypoint.s…"   Up                  
C2S-redis          "redis-server"           Up                  6379/tcp
```

## Database Setup

### Step 5: Run Migrations

```bash
# Create database tables
docker-compose exec c2s python manage.py migrate

# Expected output: List of applied migrations
```

### Step 6: Create Superuser

```bash
# Create admin account
docker-compose exec c2s python manage.py createsuperuser

# You'll be prompted for:
# - Mobile number (10 digits)
# - Password
# - Confirm password
```

Example:
```bash
Mobile number: 9876543210
Password: ********
Password (again): ********
Superuser created successfully.
```

### Step 7: Load Initial Data (Optional)

```bash
# If you have fixtures or initial data
docker-compose exec c2s python manage.py loaddata initial_data.json
```

## Running the Application

### Access the Application

- **Main Application**: http://localhost
- **Admin Panel**: http://localhost/void/
- **API Endpoints**: 
  - User API: http://localhost/user/
  - Cab API: http://localhost/cab/
  - D2D API: http://localhost/d2d/

### Test the Installation

1. **Access Admin Panel:**
   - Navigate to http://localhost/void/
   - Login with your superuser credentials

2. **Test API Endpoints:**
   ```bash
   # Test health endpoint (if configured)
   curl http://localhost/user/
   ```

3. **Check Logs:**
   ```bash
   # View all logs
   docker-compose logs

   # View specific service logs
   docker-compose logs c2s
   docker-compose logs nginx
   docker-compose logs postgres
   ```

## Configuration

### Configure Django Settings

#### Production Settings

For production, update `django/c2s/settings.py`:

```python
# Security Settings
DEBUG = False
ALLOWED_HOSTS = ['yourdomain.com', 'www.yourdomain.com']

# HTTPS Settings
SECURE_SSL_REDIRECT = True
SESSION_COOKIE_SECURE = True
CSRF_COOKIE_SECURE = True
SECURE_HSTS_SECONDS = 31536000
SECURE_HSTS_INCLUDE_SUBDOMAINS = True
SECURE_HSTS_PRELOAD = True
```

### Configure Nginx

Edit `nginx/nginx.conf` for custom configurations:

```nginx
# Add SSL configuration
server {
    listen 443 ssl http2;
    server_name yourdomain.com;
    
    ssl_certificate /etc/nginx/ssl/cert.pem;
    ssl_certificate_key /etc/nginx/ssl/key.pem;
    
    # ... rest of configuration
}
```

### Configure Database Backups

```bash
# Enable automatic backups
# Edit docker-compose.yml to uncomment backup script
```

## Troubleshooting

### Common Issues

#### Port Already in Use

**Error:** `Port 80 is already allocated`

**Solution:**
```bash
# Stop conflicting service
sudo service apache2 stop  # or nginx stop

# Or change port in docker-compose.yml
ports:
  - "8080:80"  # Use port 8080 instead
```

#### Database Connection Error

**Error:** `could not connect to server: Connection refused`

**Solution:**
```bash
# Check if postgres is running
docker-compose ps postgres

# Restart postgres
docker-compose restart postgres

# Check logs
docker-compose logs postgres
```

#### Migration Errors

**Error:** `django.db.migrations.exceptions.InconsistentMigrationHistory`

**Solution:**
```bash
# Reset migrations (DANGER: Deletes all data!)
docker-compose exec c2s python manage.py migrate --fake-initial

# Or start fresh
docker-compose down -v
docker-compose up -d
docker-compose exec c2s python manage.py migrate
```

#### Permission Errors

**Error:** `Permission denied`

**Solution:**
```bash
# Fix file permissions
sudo chown -R $USER:$USER .

# Or run docker with sudo (not recommended)
sudo docker-compose up -d
```

### View Logs

```bash
# All services
docker-compose logs

# Specific service
docker-compose logs c2s

# Follow logs in real-time
docker-compose logs -f

# Last 100 lines
docker-compose logs --tail=100
```

### Restart Services

```bash
# Restart all services
docker-compose restart

# Restart specific service
docker-compose restart c2s

# Rebuild and restart
docker-compose up -d --build
```

## Production Deployment

### Pre-deployment Checklist

- [ ] `DEBUG = False` in settings
- [ ] Strong `SECRET_KEY` generated
- [ ] Secure database password set
- [ ] `ALLOWED_HOSTS` configured
- [ ] HTTPS/SSL configured
- [ ] Security headers enabled
- [ ] Database backups configured
- [ ] Monitoring set up
- [ ] Firewall configured
- [ ] Regular update schedule planned

### Security Hardening

```bash
# Update all packages
sudo apt-get update && sudo apt-get upgrade -y

# Configure firewall
sudo ufw allow 22/tcp  # SSH
sudo ufw allow 80/tcp  # HTTP
sudo ufw allow 443/tcp # HTTPS
sudo ufw enable

# Set up fail2ban
sudo apt-get install -y fail2ban
sudo systemctl enable fail2ban
```

### SSL Configuration

```bash
# Install Certbot
sudo apt-get install -y certbot python3-certbot-nginx

# Obtain SSL certificate
sudo certbot --nginx -d yourdomain.com -d www.yourdomain.com

# Auto-renewal
sudo certbot renew --dry-run
```

### Performance Optimization

```bash
# Increase Docker resources if needed
# Edit Docker Desktop settings or:

# Optimize PostgreSQL
# Edit postgres/postgresql.conf
```

## Next Steps

After successful installation:

1. Read the [User Guide](docs/USER_GUIDE.md)
2. Check [API Documentation](docs/API_DOCS.md)
3. Review [Security Policy](SECURITY.md)
4. Join our community discussions

## Getting Help

If you encounter issues:

1. Check this guide's troubleshooting section
2. Search [existing issues](https://github.com/WYV-2022/C2S_docker/issues)
3. Ask in [GitHub Discussions](https://github.com/WYV-2022/C2S_docker/discussions)
4. Create a [new issue](https://github.com/WYV-2022/C2S_docker/issues/new)

## Additional Resources

- [Docker Documentation](https://docs.docker.com/)
- [Django Documentation](https://docs.djangoproject.com/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [Nginx Documentation](https://nginx.org/en/docs/)

---

**Congratulations! You've successfully installed C2S!** 🎉

For more information, visit our [GitHub Repository](https://github.com/WYV-2022/C2S_docker)
