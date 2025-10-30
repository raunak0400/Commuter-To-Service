# Pull Request Template

## Description

<!-- Provide a brief description of the changes in this PR -->

## Type of Change

<!-- Mark the relevant option with an "x" -->

- [ ] 🐛 Bug fix (non-breaking change which fixes an issue)
- [ ] ✨ New feature (non-breaking change which adds functionality)
- [ ] 💥 Breaking change (fix or feature that would cause existing functionality to not work as expected)
- [ ] 📝 Documentation update
- [ ] 🎨 Style update (formatting, renaming)
- [ ] ♻️ Code refactoring (no functional changes)
- [ ] ⚡ Performance improvement
- [ ] ✅ Test update
- [ ] 🔧 Configuration change
- [ ] 🔒 Security fix

## Related Issues

<!-- Link related issues here using keywords like "Fixes", "Closes", "Resolves" -->

Fixes #(issue number)
Closes #(issue number)

## Changes Made

<!-- List the main changes made in this PR -->

- Change 1
- Change 2
- Change 3

## Screenshots / Videos

<!-- If applicable, add screenshots or videos to demonstrate the changes -->

**Before:**
<!-- Screenshot/description of before state -->

**After:**
<!-- Screenshot/description of after state -->

## Testing

<!-- Describe the tests you ran and how to reproduce them -->

### Test Configuration
- **OS**: 
- **Browser** (if applicable):
- **Docker Version**:

### Test Cases

- [ ] Test case 1
- [ ] Test case 2
- [ ] Test case 3

### How to Test

1. Step 1
2. Step 2
3. Step 3

## Checklist

<!-- Mark completed items with an "x" -->

### Code Quality
- [ ] My code follows the style guidelines of this project
- [ ] I have performed a self-review of my own code
- [ ] I have commented my code, particularly in hard-to-understand areas
- [ ] My changes generate no new warnings
- [ ] I have run `flake8` and `black` (or similar linters)

### Documentation
- [ ] I have updated the documentation accordingly
- [ ] I have updated the CHANGELOG.md
- [ ] I have added docstrings to new functions/classes
- [ ] I have updated the README if needed

### Testing
- [ ] I have added tests that prove my fix is effective or that my feature works
- [ ] New and existing unit tests pass locally with my changes
- [ ] I have tested the changes in a Docker environment
- [ ] I have checked for any breaking changes

### Database & Migrations
- [ ] I have created necessary migrations for model changes
- [ ] Migrations are reversible
- [ ] I have tested the migrations in a clean database

### Security
- [ ] I have reviewed my code for security vulnerabilities
- [ ] I have not exposed any sensitive information
- [ ] I have not introduced any SQL injection risks
- [ ] I have not introduced any XSS vulnerabilities

## Dependencies

<!-- List any new dependencies added -->

- [ ] No new dependencies
- [ ] New dependencies added (list them below)

**New Dependencies:**
- package-name==version - reason for addition

## Breaking Changes

<!-- If this PR introduces breaking changes, describe them here -->

- [ ] No breaking changes
- [ ] Breaking changes (describe below)

**Breaking Changes:**
<!-- Describe the breaking changes and migration path -->

## Deployment Notes

<!-- Any special notes for deployment? -->

- [ ] No special deployment steps required
- [ ] Requires database migration
- [ ] Requires environment variable changes
- [ ] Requires manual steps (describe below)

**Manual Steps:**
<!-- List manual deployment steps if any -->

## Additional Context

<!-- Add any other context about the pull request here -->

## Reviewer Notes

<!-- Any specific areas you want reviewers to focus on? -->

---

## For Reviewers

### Review Checklist

- [ ] Code quality is acceptable
- [ ] Tests are adequate and passing
- [ ] Documentation is complete
- [ ] No security concerns
- [ ] Changes align with project goals
- [ ] Breaking changes are justified and documented

### Approval

- [ ] Approved
- [ ] Request changes
- [ ] Comment

---

**Thank you for contributing to C2S! 🎉**
