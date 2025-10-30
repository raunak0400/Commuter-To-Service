# 🚀 Quick Start Guide

Get C2S up and running in **5 minutes**!

## Prerequisites Check ✅

Before starting, verify you have:

```bash
docker --version    # Should show 20.10+
docker-compose --version    # Should show 1.29+
git --version    # Should show 2.0+
```

Don't have them? [Install Docker](https://docs.docker.com/get-docker/) • [Install Git](https://git-scm.com/downloads)

---

## 🎯 Three Ways to Start

Choose your preferred method:

### Method 1: One-Line Magic ✨ (Recommended)

```bash
git clone https://github.com/raunak0400/Commuter-To-Service.git && cd Commuter-To-Service && cp .env.example .env && docker-compose up -d && sleep 10 && docker-compose exec c2s python manage.py migrate && echo "🎉 C2S is ready at http://localhost"
```

### Method 2: Using Makefile 🛠️

```bash
# Clone repository
git clone https://github.com/raunak0400/Commuter-To-Service.git
cd Commuter-To-Service

# Complete installation
make install

# Access at http://localhost
```

### Method 3: Step-by-Step 📋

```bash
# 1. Clone
git clone https://github.com/raunak0400/Commuter-To-Service.git
cd Commuter-To-Service

# 2. Configure
cp .env.example .env
# Edit .env if needed (optional for quick start)

# 3. Start services
docker-compose up -d

# 4. Wait for services to be ready (about 30 seconds)
docker-compose logs -f c2s

# 5. Run migrations
docker-compose exec c2s python manage.py migrate

# 6. Create admin user
docker-compose exec c2s python manage.py createsuperuser
# Enter: Mobile number (10 digits), Password, Password (again)

# 7. Done! 🎉
```

---

## 🌐 Access Your Application

Once installation is complete:

| Service | URL | Credentials |
|---------|-----|-------------|
| **Admin Panel** | http://localhost/void/ | Use superuser created in step 6 |
| **API Endpoints** | http://localhost/user/ | - |
| **API Docs** | [API_DOCS.md](API_DOCS.md) | - |

---

## 🧪 Quick Test

Verify everything works:

```bash
# Check services status
docker-compose ps

# Test API endpoint
curl http://localhost/user/

# View logs
docker-compose logs -f

# Stop viewing logs: Ctrl+C
```

Expected output for `docker-compose ps`:
```
NAME                STATUS              PORTS
C2S-Django         Up                  
C2S-Nginx          Up                  0.0.0.0:80->80/tcp
C2S-PostgresDB     Up                  
C2S-redis          Up                  6379/tcp
```

---

## 🎮 Next Steps

Now that C2S is running, here's what to do:

### 1. Log in to Admin Panel

```
URL: http://localhost/void/
Username: Your mobile number
Password: Your password
```

### 2. Create Your First Route

1. Go to **Cab Services** → **Routes**
2. Click **Add Route**
3. Fill in route details
4. Save

### 3. Add Pickup Points

1. Go to **Cab Services** → **Pickup Points**
2. Click **Add Pickup Point**
3. Add GPS coordinates
4. Assign to route
5. Save

### 4. Register a Cab

1. Go to **Cab Services** → **Cabs**
2. Click **Add Cab**
3. Fill registration details
4. Assign to route
5. Save

### 5. Create a Batch

1. Go to **Cab Services** → **Batches**
2. Click **Add Batch**
3. Set times
4. Save

### 6. Test the API

```bash
# Get routes
curl http://localhost/cab/routes/

# Get batches
curl http://localhost/cab/batches/

# Get pickup points
curl http://localhost/cab/pickup-points/
```

---

## 🔧 Common Commands

### Starting & Stopping

```bash
# Start
docker-compose up -d

# Stop
docker-compose down

# Restart
docker-compose restart

# View logs
docker-compose logs -f
```

### Database

```bash
# Run migrations
docker-compose exec c2s python manage.py migrate

# Create superuser
docker-compose exec c2s python manage.py createsuperuser

# Backup database
docker-compose exec postgres pg_dump -U postgres c2s_db > backup.sql
```

### Using Makefile

```bash
make help           # Show all commands
make up             # Start services
make down           # Stop services
make logs           # View logs
make migrate        # Run migrations
make superuser      # Create superuser
make backup         # Backup database
```

---

## ❗ Troubleshooting

### Port 80 Already in Use

```bash
# Option 1: Stop conflicting service
sudo service apache2 stop

# Option 2: Use different port
# Edit docker-compose.yml, change "80:80" to "8080:80"
# Access at http://localhost:8080
```

### Containers Won't Start

```bash
# Check logs
docker-compose logs

# Rebuild containers
docker-compose down
docker-compose up -d --build
```

### Database Connection Error

```bash
# Restart postgres
docker-compose restart postgres

# Check postgres logs
docker-compose logs postgres

# Verify environment variables
cat .env
```

### Permission Denied

```bash
# Fix file permissions
sudo chown -R $USER:$USER .

# Or run with sudo (not recommended)
sudo docker-compose up -d
```

---

## 📚 Learn More

- **Full Documentation**: [README.md](README.md)
- **Installation Guide**: [INSTALL.md](INSTALL.md)
- **API Documentation**: [API_DOCS.md](API_DOCS.md)
- **Contributing**: [CONTRIBUTING.md](CONTRIBUTING.md)
- **Docker Guide**: [DOCKER.md](DOCKER.md)

---

## 🆘 Need Help?

- 📖 Check [FAQ in README](README.md#faq)
- 🐛 [Report Issues](https://github.com/raunak0400/Commuter-To-Service/issues)
- 💬 [Ask Questions](https://github.com/raunak0400/Commuter-To-Service/discussions)
- 📧 Email: support@c2s-project.com

---

## 🎉 You're All Set!

C2S is now running on your machine. Happy coding!

**What's next?**
1. ⭐ [Star the repository](https://github.com/raunak0400/Commuter-To-Service)
2. 🍴 [Fork it](https://github.com/raunak0400/Commuter-To-Service/fork)
3. 🤝 [Contribute](CONTRIBUTING.md)
4. 📢 Share with others!

---

<div align="center">

**Made with ❤️ by the C2S Team**

[Documentation](README.md) • [Contributing](CONTRIBUTING.md) • [License](LICENSE)

</div>
