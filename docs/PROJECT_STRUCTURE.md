# Project Structure

This document provides an overview of the SMO (Sewing Machine Operations) System project structure, explaining the purpose of each directory and file.

## Root Directory

```
smo-system/
├── .gitignore
├── CHANGELOG.md
├── LICENSE
├── README.md
├── docs/
├── screenshots/
├── scripts/
├── smo_flutter/
└── smo_springboot/
```

### Root Files
- **.gitignore**: Specifies files and directories that Git should ignore
- **CHANGELOG.md**: Tracks all notable changes to the project
- **LICENSE**: The project's license information (MIT License)
- **README.md**: Main project documentation and overview

### Root Directories
- **docs/**: Comprehensive documentation files
- **screenshots/**: Application screenshots for documentation
- **scripts/**: Setup and utility scripts

## Flutter Frontend (smo_flutter/)

```
smo_flutter/
├── .gitignore
├── .metadata
├── README.md
├── analysis_options.yaml
├── pubspec.lock
├── pubspec.yaml
├── android/
├── ios/
├── lib/
├── linux/
├── macos/
├── test/
├── web/
└── windows/
```

### Key Configuration Files
- **pubspec.yaml**: Flutter project configuration, dependencies, and metadata
- **analysis_options.yaml**: Dart analysis and linting rules
- **.metadata**: IDE-specific metadata (auto-generated)

### Platform Directories
- **android/**: Android-specific code and configuration
- **ios/**: iOS-specific code and configuration
- **linux/**: Linux desktop support
- **macos/**: macOS desktop support
- **web/**: Web deployment files
- **windows/**: Windows desktop support

### Source Code (lib/)
```
lib/
├── add_order_screen.dart
├── app_config.dart
├── app_theme.dart
├── custom_drawer.dart
├── cutter_dashboard.dart
├── cutter_screen.dart
├── floor_manager_dashboard.dart
├── floor_manager_screen.dart
├── login_screen.dart
├── main.dart
├── models.dart
├── order_card.dart
├── order_details_screen.dart
├── profile_page.dart
├── qr_scanner_screen.dart
├── settings_page.dart
├── worker_dashboard.dart
└── worker_screen.dart
```

#### Core Components
- **main.dart**: Application entry point and theme management
- **app_config.dart**: Application configuration settings (base URLs, etc.)
- **app_theme.dart**: Theme definitions, colors, and styling
- **models.dart**: Data models for API communication
- **custom_drawer.dart**: Reusable navigation drawer component

#### Authentication
- **login_screen.dart**: User authentication interface

#### Role-Based Screens
- **floor_manager_screen.dart**: Main screen for Floor Managers
- **worker_screen.dart**: Main screen for Workers
- **cutter_screen.dart**: Main screen for Cutters

#### Dashboards
- **floor_manager_dashboard.dart**: Analytics dashboard for Floor Managers
- **worker_dashboard.dart**: Performance dashboard for Workers
- **cutter_dashboard.dart**: Performance dashboard for Cutters

#### Utilities
- **order_card.dart**: Reusable component for displaying order information
- **order_details_screen.dart**: Detailed order information and analytics
- **profile_page.dart**: User profile management
- **settings_page.dart**: Application settings and preferences
- **qr_scanner_screen.dart**: QR code scanning functionality
- **add_order_screen.dart**: Interface for creating new orders

#### Testing (test/)
```
test/
└── widget_test.dart
```

## Spring Boot Backend (smo_springboot/)

```
smo_springboot/
├── .classpath
├── .factorypath
├── .gitattributes
├── .gitignore
├── .project
├── HELP.md
├── mvnw
├── mvnw.cmd
├── pom.xml
├── .mvn/
├── .settings/
└── src/
    ├── main/
    │   ├── java/
    │   │   └── com/example/smo/
    │   │       ├── controller/
    │   │       ├── model/
    │   │       ├── repository/
    │   │       ├── service/
    │   │       └── SmoApplication.java
    │   └── resources/
    │       ├── application.properties
    │       ├── static/
    │       └── templates/
    └── test/
        └── java/
            └── com/example/smo/
```

### Build Configuration
- **pom.xml**: Maven project configuration and dependencies
- **mvnw**: Maven wrapper script (Unix)
- **mvnw.cmd**: Maven wrapper script (Windows)
- **.mvn/**: Maven wrapper files

### Source Code (src/main/java/)
```
com/example/smo/
├── SmoApplication.java
├── controller/
├── model/
├── repository/
└── service/
```

#### Main Application
- **SmoApplication.java**: Spring Boot application entry point

#### MVC Components
- **controller/**: REST API endpoints
  - AuthController.java: Authentication endpoints
  - OrderController.java: Order management endpoints
  - EmployeeController.java: Employee data endpoints
  - CuttingController.java: Cutting operations endpoints
  - BundleController.java: Bundle processing endpoints

- **model/**: Data models and entities
  - Employee.java: Employee entity
  - Order.java: Order entity
  - Cutting.java: Cutting operation entity
  - Bundle.java: Bundle processing entity

- **repository/**: Database access interfaces
  - EmployeeRepository.java: Employee data access
  - OrderRepository.java: Order data access
  - CuttingRepository.java: Cutting data access
  - BundleRepository.java: Bundle data access

- **service/**: Business logic implementations
  - AuthService.java: Authentication logic
  - OrderService.java: Order business logic
  - EmployeeService.java: Employee management logic
  - CuttingService.java: Cutting operations logic
  - BundleService.java: Bundle processing logic

### Configuration (src/main/resources/)
- **application.properties**: Application configuration
- **static/**: Static web resources
- **templates/**: Server-side templates

### Testing (src/test/java/)
- Unit and integration tests for backend components

## Documentation (docs/)

```
docs/
├── API_DOCUMENTATION.md
├── ARCHITECTURE.md
├── CONTRIBUTING.md
├── DEPLOYMENT_GUIDE.md
├── PROJECT_STRUCTURE.md
└── USER_GUIDE.md
```

- **API_DOCUMENTATION.md**: Detailed API endpoints and usage
- **ARCHITECTURE.md**: System architecture and design patterns
- **CONTRIBUTING.md**: Guidelines for contributing to the project
- **DEPLOYMENT_GUIDE.md**: Instructions for deploying the application
- **PROJECT_STRUCTURE.md**: This document
- **USER_GUIDE.md**: Comprehensive user manual

## Screenshots (screenshots/)

Directory for storing application screenshots used in documentation.

## Scripts (scripts/)

```
scripts/
├── setup.sh
└── setup.bat
```

- **setup.sh**: Unix setup script
- **setup.bat**: Windows setup script

## IDE Configuration

### Android Studio / IntelliJ IDEA
The project includes configuration files for JetBrains IDEs:
- **.idea/**: IDE-specific settings (auto-generated)
- **.iml**: Module configuration files

### VS Code
- **.vscode/**: VS Code settings and configurations

## Version Control

### Git
- **.git/**: Git repository metadata
- **.gitignore**: Files and directories to exclude from version control

## Build Artifacts

These directories are generated during the build process and should not be committed:

- **build/**: Flutter build outputs
- **target/**: Maven build outputs
- **.dart_tool/**: Dart tool outputs
- **.pub/**: Pub package management
- **.gradle/**: Gradle build cache

## Dependencies

### Flutter Dependencies
Managed in `pubspec.yaml`:
- **mobile_scanner**: QR code scanning
- **http**: HTTP client for API communication
- **shared_preferences**: Local data storage
- **flutter_test**: Testing framework

### Spring Boot Dependencies
Managed in `pom.xml`:
- **spring-boot-starter-web**: Web application framework
- **spring-boot-starter-data-jpa**: JPA and Hibernate
- **mysql-connector-java**: MySQL database driver
- **spring-boot-starter-test**: Testing framework