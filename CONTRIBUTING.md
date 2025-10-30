# Contributing to C2S (Commuter to School)

First off, thank you for considering contributing to C2S! It's people like you that make C2S such a great tool. 🎉

## 📋 Table of Contents

- [Code of Conduct](#code-of-conduct)
- [Getting Started](#getting-started)
- [How Can I Contribute?](#how-can-i-contribute)
- [Development Setup](#development-setup)
- [Coding Standards](#coding-standards)
- [Commit Guidelines](#commit-guidelines)
- [Pull Request Process](#pull-request-process)
- [Testing](#testing)
- [Documentation](#documentation)
- [Community](#community)

## 📜 Code of Conduct

This project and everyone participating in it is governed by our [Code of Conduct](CODE_OF_CONDUCT.md). By participating, you are expected to uphold this code. Please report unacceptable behavior to the project maintainers.

## 🚀 Getting Started

### Prerequisites

Before contributing, make sure you have:
- Git installed
- Docker and Docker Compose
- A GitHub account
- Basic knowledge of Django and Python
- Familiarity with REST APIs

### First Time Contributors

If you're new to open source, welcome! Here are some resources:
- [How to Contribute to Open Source](https://opensource.guide/how-to-contribute/)
- [First Contributions](https://github.com/firstcontributions/first-contributions)
- [GitHub Flow](https://guides.github.com/introduction/flow/)

## 🤔 How Can I Contribute?

### 🐛 Reporting Bugs

Before creating bug reports, please check existing issues to avoid duplicates. When creating a bug report, include:

- **Clear title**: Use a descriptive title
- **Description**: Explain the problem clearly
- **Steps to reproduce**: Step-by-step instructions
- **Expected behavior**: What you expected to happen
- **Actual behavior**: What actually happened
- **Environment**: OS, Docker version, browser, etc.
- **Screenshots**: If applicable
- **Logs**: Relevant error messages or logs

**Example Bug Report:**
```markdown
## Bug: User cannot login with valid credentials

**Environment:**
- OS: Windows 11
- Docker: 20.10.21
- Browser: Chrome 118

**Steps to reproduce:**
1. Navigate to login page
2. Enter valid mobile number: 1234567890
3. Enter correct password
4. Click login button

**Expected:** User should be logged in and redirected to dashboard

**Actual:** Error message "Invalid credentials" appears

**Logs:**
```
[ERROR] Authentication failed for user 1234567890
```
```

### 💡 Suggesting Enhancements

Enhancement suggestions are tracked as GitHub issues. When creating an enhancement suggestion:

- **Use a clear title**: Describe the enhancement
- **Provide detailed description**: Explain the feature
- **Explain why**: Why would this be useful?
- **Provide examples**: Show how it would work
- **Consider alternatives**: Mention other solutions you've considered

### 📝 Documentation Improvements

Documentation is crucial! You can help by:
- Fixing typos or clarifying unclear sections
- Adding examples
- Writing tutorials
- Translating documentation
- Improving API documentation

### 💻 Code Contributions

Ready to write code? Great! Here's how:

## 🛠 Development Setup

### 1. Fork and Clone

```bash
# Fork the repository on GitHub, then clone your fork
git clone https://github.com/YOUR-USERNAME/C2S_docker.git
cd C2S_docker

# Add upstream remote
git remote add upstream https://github.com/WYV-2022/C2S_docker.git
```

### 2. Create a Branch

```bash
# Create a branch for your feature or fix
git checkout -b feature/your-feature-name
# or
git checkout -b fix/bug-description
```

**Branch naming conventions:**
- `feature/` - New features
- `fix/` - Bug fixes
- `docs/` - Documentation changes
- `refactor/` - Code refactoring
- `test/` - Adding tests
- `chore/` - Maintenance tasks

### 3. Set Up Environment

```bash
# Copy environment file
cp .env.example .env

# Edit .env with your local configuration
# Generate a new SECRET_KEY for development
```

### 4. Build and Run

```bash
# Build containers
docker-compose build

# Start services
docker-compose up -d

# Run migrations
docker-compose exec c2s python manage.py migrate

# Create superuser
docker-compose exec c2s python manage.py createsuperuser
```

### 5. Verify Setup

```bash
# Check all services are running
docker-compose ps

# View logs
docker-compose logs -f

# Access the application
# Open http://localhost in your browser
```

## 📏 Coding Standards

### Python Code Style

We follow [PEP 8](https://pep8.org/) style guide:

```python
# Good
def calculate_trip_distance(start_point, end_point):
    """Calculate distance between two points."""
    return math.sqrt(
        (end_point.lat - start_point.lat) ** 2 +
        (end_point.lon - start_point.lon) ** 2
    )

# Bad
def calc(s,e):
    return math.sqrt((e.lat-s.lat)**2+(e.lon-s.lon)**2)
```

### Django Best Practices

```python
# Use Django ORM instead of raw SQL
# Good
commuters = Commuter.objects.filter(is_coming=True)

# Avoid
cursor.execute("SELECT * FROM commuters WHERE is_coming=True")

# Use model managers for complex queries
# Good
class CommuterManager(models.Manager):
    def active_commuters(self):
        return self.filter(is_coming=True, user__is_active=True)

# Use serializers for data validation
# Good
serializer = CommuterSerializer(data=request.data)
if serializer.is_valid():
    serializer.save()
```

### Code Quality Tools

We recommend using:

```bash
# Format code with black
pip install black
black django/

# Sort imports with isort
pip install isort
isort django/

# Lint with flake8
pip install flake8
flake8 django/

# Type checking with mypy
pip install mypy
mypy django/
```

### Documentation

All code should be well-documented:

```python
def create_batch(batch_name: str, start_time: time, admin_code: str) -> Batch:
    """
    Create a new batch for cab scheduling.
    
    Args:
        batch_name: Name of the batch (e.g., "Morning Batch")
        start_time: Start time for the batch
        admin_code: UUID of the admin creating the batch
    
    Returns:
        Batch: The created batch instance
    
    Raises:
        ValidationError: If batch_name already exists
        
    Example:
        >>> batch = create_batch("Morning", time(8, 0), admin_uuid)
        >>> print(batch.batchName)
        "Morning"
    """
    # Implementation
```

## 📝 Commit Guidelines

### Commit Message Format

We follow [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>(<scope>): <subject>

<body>

<footer>
```

**Types:**
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes (formatting, missing semicolons, etc.)
- `refactor`: Code refactoring
- `test`: Adding or updating tests
- `chore`: Maintenance tasks
- `perf`: Performance improvements

**Examples:**

```bash
# Feature
git commit -m "feat(cab): add real-time location tracking"

# Bug fix
git commit -m "fix(auth): resolve login redirect issue"

# Documentation
git commit -m "docs(readme): update installation instructions"

# With body
git commit -m "feat(api): add batch filtering endpoint

- Add query parameters for date range
- Add filtering by admin code
- Update API documentation"
```

### Commit Best Practices

- Write clear, concise commit messages
- Keep commits atomic (one logical change per commit)
- Commit often
- Don't commit commented-out code
- Don't commit temporary files
- Reference issues in commits: `fixes #123` or `closes #456`

## 🔄 Pull Request Process

### Before Submitting

1. **Update your branch:**
   ```bash
   git fetch upstream
   git rebase upstream/main
   ```

2. **Run tests:**
   ```bash
   docker-compose exec c2s python manage.py test
   ```

3. **Check code quality:**
   ```bash
   flake8 django/
   black --check django/
   ```

4. **Update documentation** if needed

### Submitting the PR

1. **Push your branch:**
   ```bash
   git push origin feature/your-feature-name
   ```

2. **Create Pull Request** on GitHub

3. **Fill in the PR template:**
   ```markdown
   ## Description
   Brief description of changes
   
   ## Type of Change
   - [ ] Bug fix
   - [ ] New feature
   - [ ] Documentation update
   - [ ] Code refactoring
   
   ## Related Issues
   Fixes #123
   
   ## Changes Made
   - Added X feature
   - Fixed Y bug
   - Updated Z documentation
   
   ## Testing
   - [ ] Tests pass locally
   - [ ] Added new tests
   - [ ] Manual testing completed
   
   ## Screenshots (if applicable)
   
   ## Checklist
   - [ ] Code follows project style guidelines
   - [ ] Self-reviewed code
   - [ ] Commented complex code
   - [ ] Updated documentation
   - [ ] No new warnings
   - [ ] Added tests
   - [ ] All tests pass
   ```

### PR Review Process

1. **Automated checks** will run (if configured)
2. **Maintainers will review** your code
3. **Address feedback** by pushing new commits
4. **PR will be merged** once approved

### After PR is Merged

1. **Delete your branch:**
   ```bash
   git branch -d feature/your-feature-name
   git push origin --delete feature/your-feature-name
   ```

2. **Update your main branch:**
   ```bash
   git checkout main
   git pull upstream main
   ```

## 🧪 Testing

### Running Tests

```bash
# Run all tests
docker-compose exec c2s python manage.py test

# Run specific app tests
docker-compose exec c2s python manage.py test cab_services

# Run specific test class
docker-compose exec c2s python manage.py test cab_services.tests.RoutesTestCase

# Run with coverage
docker-compose exec c2s coverage run --source='.' manage.py test
docker-compose exec c2s coverage report
```

### Writing Tests

```python
# django/cab_services/tests.py
from django.test import TestCase
from .models import Routes, Batch

class RoutesTestCase(TestCase):
    def setUp(self):
        """Set up test data"""
        self.route = Routes.objects.create(
            routeName="Test Route",
            adminCode=None
        )
    
    def test_route_creation(self):
        """Test route is created correctly"""
        self.assertEqual(self.route.routeName, "Test Route")
        self.assertIsNotNone(self.route.id)
    
    def test_route_str_representation(self):
        """Test string representation"""
        self.assertEqual(str(self.route), "Test Route")
```

### Test Coverage

We aim for at least 80% test coverage. Check coverage with:

```bash
docker-compose exec c2s coverage report
docker-compose exec c2s coverage html
```

## 📚 Documentation

### API Documentation

When adding new endpoints, document them:

```python
# django/cab_services/views.py
class BatchViewSet(viewsets.ModelViewSet):
    """
    API endpoint for managing batches.
    
    list: Return a list of all batches
    create: Create a new batch
    retrieve: Return a specific batch
    update: Update a batch
    destroy: Delete a batch
    """
    queryset = Batch.objects.all()
    serializer_class = BatchSerializer
```

### README Updates

Update README.md if you:
- Add new features
- Change installation process
- Modify configuration
- Add dependencies

## 👥 Community

### Getting Help

- **Issues**: Check existing issues or create a new one
- **Discussions**: Join GitHub Discussions for questions
- **Discord/Slack**: Join our community (if available)

### Code Review

When reviewing others' PRs:
- Be respectful and constructive
- Explain your suggestions
- Approve if changes look good
- Request changes if needed

### Recognition

Contributors will be:
- Listed in CONTRIBUTORS.md
- Mentioned in release notes
- Credited in the project

## 🎯 Good First Issues

Look for issues labeled:
- `good first issue` - Great for newcomers
- `help wanted` - We need help with these
- `documentation` - Documentation improvements
- `bug` - Bug fixes needed

## 📋 Checklist for Contributors

Before submitting your contribution:

- [ ] Code follows project style guidelines
- [ ] Comments added to complex code
- [ ] Documentation updated
- [ ] Tests added/updated
- [ ] All tests pass
- [ ] No console errors or warnings
- [ ] Commit messages follow guidelines
- [ ] Branch is up-to-date with main
- [ ] PR description is complete

## 🙏 Thank You!

Thank you for contributing to C2S! Every contribution, no matter how small, makes a difference.

---

**Questions?** Open an issue or reach out to the maintainers.

**Happy Coding! 🚀**
