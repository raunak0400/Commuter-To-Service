# Changelog

All notable changes to the C2S (Commuter to School) project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Planned
- Two-factor authentication (2FA)
- Mobile application support
- Advanced analytics dashboard
- Push notifications for trip updates
- Payment gateway integration
- Multi-language support

## [1.0.0] - 2024-02-06

### Added
- Initial release of C2S platform
- Docker-based deployment with Docker Compose
- Multi-role user management system (Admin, SubAdmin, Driver, Commuter)
- Mobile-based authentication system
- Cab service management features
  - Route creation and management
  - Pick-up point configuration with GPS coordinates
  - Batch scheduling with time management
  - Cab registration with capacity tracking
- Door-to-Door (D2D) journey logging system
  - Real-time trip tracking
  - WebSocket support for live updates
  - Commuter attendance tracking
  - Trip start/end time management
- Database integration with PostgreSQL
- Redis caching for improved performance
- Nginx reverse proxy configuration
- Automated database migrations
- RESTful API with Django REST Framework
- WebSocket support via Django Channels
- Security features
  - CSRF protection
  - XSS prevention
  - Security headers (HSTS, X-Frame-Options, etc.)
  - SQL injection protection via Django ORM
- Database backup scripts
- Admin panel for system management
- API documentation structure

### Infrastructure
- Docker containerization for all services
- Nginx web server configuration
- PostgreSQL database with automated initialization
- Redis for session management and caching
- Persistent volume management
- Network isolation with Docker bridge network
- Environment-based configuration

### Documentation
- Comprehensive README with installation instructions
- API endpoint documentation
- Docker setup guide
- Environment configuration examples

### Database Schema
- User management tables
  - Custom User model with mobile authentication
  - SubAdmin, Driver, and Commuter profiles
- Cab services tables
  - Routes with admin assignment
  - Batches with time scheduling
  - Pick-up points with geolocation
  - Cab registration with route assignment
- Journey logging tables
  - D2D logs with trip tracking
  - Commuter lists per trip
  - Time-stamped journey records

### API Endpoints
- `/user/` - User management and authentication
- `/cab/` - Cab services and route management
- `/d2d/` - Journey logging and tracking
- `/void/` - Admin panel access

### Security
- Environment variable management for sensitive data
- PostgreSQL with secure connections
- Redis security configuration
- Nginx security headers
- Django security middleware

### Development
- Python 3.x support
- Django 4.2.5 framework
- Django REST Framework 3.14.0
- Django Channels 4.0.0 for WebSockets
- psycopg2 for PostgreSQL connectivity
- Redis integration

## [0.1.0] - Development Phase

### Development Milestones
- Initial project structure setup
- Database schema design
- User authentication implementation
- Basic CRUD operations
- Docker configuration
- Testing framework setup

---

## Version History

### Version Numbering

We use [Semantic Versioning](https://semver.org/):
- **MAJOR** version for incompatible API changes
- **MINOR** version for new functionality in a backward compatible manner
- **PATCH** version for backward compatible bug fixes

### Release Types

- **[Unreleased]** - Changes that are planned or in development
- **[X.Y.Z]** - Released versions with date
- **Development Phase** - Pre-release development

### Change Categories

- **Added** - New features
- **Changed** - Changes in existing functionality
- **Deprecated** - Soon-to-be removed features
- **Removed** - Removed features
- **Fixed** - Bug fixes
- **Security** - Security vulnerability fixes

---

## How to Contribute

Found a bug or want to request a feature? Please check our [Contributing Guidelines](CONTRIBUTING.md) and open an issue or pull request.

## Support

For questions or support, please visit:
- [GitHub Issues](https://github.com/WYV-2022/C2S_docker/issues)
- [GitHub Discussions](https://github.com/WYV-2022/C2S_docker/discussions)

---

[Unreleased]: https://github.com/WYV-2022/C2S_docker/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/WYV-2022/C2S_docker/releases/tag/v1.0.0
[0.1.0]: https://github.com/WYV-2022/C2S_docker/releases/tag/v0.1.0
