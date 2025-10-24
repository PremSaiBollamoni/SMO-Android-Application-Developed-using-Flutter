# Contributing to SMO System

Thank you for your interest in contributing to the SMO (Sewing Machine Operations) System! We welcome contributions from the community to help improve and expand this manufacturing operations management system.

## Table of Contents
- [Code of Conduct](#code-of-conduct)
- [Getting Started](#getting-started)
- [How to Contribute](#how-to-contribute)
- [Development Process](#development-process)
- [Coding Standards](#coding-standards)
- [Testing](#testing)
- [Documentation](#documentation)
- [Submitting Changes](#submitting-changes)
- [Community](#community)

## Code of Conduct

This project and everyone participating in it is governed by our Code of Conduct. By participating, you are expected to uphold this code. Please report unacceptable behavior to support@smo-system.com.

## Getting Started

### Prerequisites
Before you begin contributing, ensure you have the following installed:
- Flutter SDK (3.0+)
- Dart SDK (2.17+)
- Java JDK (11+)
- MySQL (8.0+)
- Git
- An IDE (Android Studio, VS Code, etc.)

### Fork and Clone
1. Fork the repository on GitHub
2. Clone your fork locally:
   ```bash
   git clone https://github.com/yourusername/smo-system.git
   cd smo-system
   ```

### Set Up Development Environment
Follow the setup instructions in the [Deployment Guide](DEPLOYMENT_GUIDE.md) to configure your local development environment.

## How to Contribute

### Reporting Bugs
Before submitting a bug report:
1. Check existing issues to avoid duplicates
2. Ensure the bug is reproducible
3. Gather relevant information (steps to reproduce, environment, etc.)

When submitting a bug report, include:
- A clear and descriptive title
- Steps to reproduce the issue
- Expected vs. actual behavior
- Screenshots if applicable
- Environment details (OS, Flutter version, etc.)

### Suggesting Enhancements
We welcome feature requests and enhancements. Before submitting:
1. Check if the feature has already been requested
2. Consider if the feature aligns with the project's goals

When submitting an enhancement request:
- Provide a clear use case
- Explain the benefits
- Include mockups or examples if possible

### Code Contributions
You can contribute by:
- Fixing bugs
- Implementing new features
- Improving documentation
- Optimizing performance
- Adding tests

## Development Process

### Branching Strategy
We follow the GitFlow branching model:
- `main`: Production-ready code
- `develop`: Integration branch for features
- `feature/*`: Feature branches
- `bugfix/*`: Bug fix branches
- `hotfix/*`: Critical production fixes

### Creating a Feature Branch
```bash
git checkout develop
git pull origin develop
git checkout -b feature/your-feature-name
```

### Development Workflow
1. Create a feature branch from `develop`
2. Implement your changes
3. Write tests for new functionality
4. Update documentation as needed
5. Commit your changes with clear messages
6. Push to your fork
7. Create a pull request

## Coding Standards

### Flutter/Dart Standards
Follow the official [Flutter style guide](https://flutter.dev/docs/development/tools/formatting) and [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines.

#### Naming Conventions
- Use `camelCase` for variables and functions
- Use `PascalCase` for classes and types
- Use `UPPER_CASE` for constants
- Prefix private members with underscore (`_`)

#### Code Structure
- Keep functions small and focused
- Use meaningful variable names
- Comment complex logic
- Follow separation of concerns

#### Example
```dart
class OrderCard extends StatelessWidget {
  final GetOrder order;
  final VoidCallback onTap;

  const OrderCard({
    super.key,
    required this.order,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      // Implementation
    );
  }
}
```

### Java/Spring Boot Standards
Follow standard Java and Spring Boot conventions:
- Use proper package structure
- Follow RESTful API design principles
- Implement proper error handling
- Use dependency injection
- Write clean, maintainable code

## Testing

### Flutter Testing
Write widget tests for UI components and unit tests for business logic.

#### Running Tests
```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/widget_test.dart

# Run with coverage
flutter test --coverage
```

#### Test Structure
```
test/
├── widget_test.dart
├── unit/
│   ├── order_test.dart
│   └── employee_test.dart
└── integration/
    └── api_test.dart
```

### Spring Boot Testing
Use JUnit for unit and integration testing.

#### Running Tests
```bash
# Run all tests
./mvnw test

# Run specific test class
./mvnw -Dtest=OrderControllerTest test
```

## Documentation

### Code Documentation
- Document public APIs
- Use meaningful comments for complex logic
- Keep README files up to date
- Update CHANGELOG.md with changes

### API Documentation
Keep the API documentation in [API_DOCUMENTATION.md](API_DOCUMENTATION.md) updated with any changes to endpoints.

### User Documentation
Update user guides when adding new features or changing existing functionality.

## Submitting Changes

### Commit Messages
Follow conventional commit messages:
- `feat:` for new features
- `fix:` for bug fixes
- `docs:` for documentation changes
- `style:` for formatting changes
- `refactor:` for code refactoring
- `test:` for adding tests
- `chore:` for maintenance tasks

Example:
```
feat: add dark mode support to dashboard
- Implement theme switching in settings
- Update all dashboard components for dark mode
- Add theme persistence using shared preferences
```

### Pull Request Process
1. Ensure your code follows the coding standards
2. Write clear, descriptive pull request titles
3. Include a detailed description of changes
4. Reference any related issues
5. Ensure all tests pass
6. Request review from maintainers

### Pull Request Template
```
## Description
Brief description of the changes

## Related Issue
Fixes #123

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Breaking change
- [ ] Documentation update

## Testing
Describe testing performed

## Screenshots
If applicable, add screenshots to help explain your changes

## Checklist
- [ ] Code follows style guidelines
- [ ] Self-review completed
- [ ] Tests added/updated
- [ ] Documentation updated
- [ ] No new warnings generated
```

## Community

### Communication Channels
- GitHub Issues: For bug reports and feature requests
- Email: support@smo-system.com for general inquiries
- Community meetings: First Friday of each month (details on Discord)

### Recognition
Contributors will be recognized in:
- README.md contributors section
- Release notes
- Annual contributor spotlight

### Mentorship
We offer mentorship opportunities for new contributors. Contact support@smo-system.com if you're interested in being mentored.

## Resources

### Learning Materials
- [Flutter Documentation](https://flutter.dev/docs)
- [Spring Boot Documentation](https://spring.io/projects/spring-boot)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [MySQL Documentation](https://dev.mysql.com/doc/)

### Tools
- [Flutter DevTools](https://flutter.dev/docs/development/tools/devtools)
- [Postman](https://www.postman.com/) for API testing
- [Docker](https://www.docker.com/) for containerization

Thank you for contributing to the SMO System! Your efforts help make manufacturing operations more efficient and streamlined.