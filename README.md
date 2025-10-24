# 🧵 SMO - Sewing Machine Operations System

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter Badge"/>
  <img src="https://img.shields.io/badge/Spring_Boot-F2F4F9?style=for-the-badge&logo=spring-boot" alt="Spring Boot Badge"/>
  <img src="https://img.shields.io/badge/MySQL-005C84?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL Badge"/>
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart Badge"/>
  <img src="https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=java&logoColor=white" alt="Java Badge"/>
</p>

<p align="center">
  <img src="https://user-images.githubusercontent.com/54733222/147480531-7b8d8e8f-1e5c-4b7d-9c8d-8e7f8e8f8e8f.png" alt="SMO App Demo" width="800"/>
</p>

## 📋 Table of Contents
- [Overview](#overview)
- [Key Features](#key-features)
- [Tech Stack](#tech-stack)
- [Architecture](#architecture)
- [Screenshots](#screenshots)
- [Installation](#installation)
- [Usage](#usage)
- [Documentation](#documentation)
- [Database Schema](#database-schema)
- [API Endpoints](#api-endpoints)
- [Contributing](#contributing)
- [License](#license)

## 🎯 Overview

**SMO (Sewing Machine Operations)** is a comprehensive manufacturing operations management system designed for the textile industry. This full-stack application streamlines production workflows, tracks worker performance, manages cutting operations, and provides real-time insights into manufacturing processes.

Built with a **Flutter frontend** and **Spring Boot backend**, SMO offers a modern, responsive interface with role-based access control for different stakeholders in the manufacturing process.

## ✨ Key Features

### 🔐 Role-Based Authentication
- Secure login system with role-based access
- Supports Floor Manager, Worker, and Cutter roles
- Session persistence for seamless user experience

### 📊 Real-Time Dashboards
- Interactive charts and visualizations
- Performance metrics tracking
- Order progress monitoring
- Productivity analytics

### 📱 Mobile-First Design
- Responsive UI optimized for mobile devices
- Dark mode support with automatic theme switching
- Intuitive navigation with custom drawer

### 📷 QR Code Integration
- QR scanning for machine and job identification
- Bundle tracking and allocation
- Streamlined workflow processes

### 🛠️ Order Management
- Create and manage production orders
- Track order status and progress
- Deadline monitoring and alerts

### 🎨 Modern UI/UX
- Material Design principles
- Smooth animations and transitions
- Consistent design language across all screens

## 🚀 Tech Stack

### Frontend
- **Flutter** - Cross-platform mobile development
- **Dart** - Programming language
- **Material Design** - UI components
- **Shared Preferences** - Local data storage

### Backend
- **Spring Boot** - Java-based web framework
- **MySQL** - Relational database
- **Maven** - Build automation tool
- **RESTful APIs** - Data communication

### Tools & Libraries
- **Mobile Scanner** - QR code scanning
- **HTTP** - API communication
- **JUnit** - Testing framework
- **Postman** - API testing

## 🏗️ Architecture

```mermaid
graph TD
    A[Flutter Mobile App] --> B{REST API}
    B --> C[Spring Boot Backend]
    C --> D[(MySQL Database)]
    
    subgraph Frontend
        A
    end
    
    subgraph Backend
        B
        C
    end
    
    subgraph Data
        D
    end
    
    E[QR Scanner] --> A
    F[Admin Dashboard] --> C
```

## 📸 Screenshots

### Login & Authentication
<p align="center">
  <img src="https://user-images.githubusercontent.com/54733222/147480532-7b8d8e8f-1e5c-4b7d-9c8d-8e7f8e8f8e90.png" alt="Login Screen" width="200"/>
  <img src="https://user-images.githubusercontent.com/54733222/147480533-7b8d8e8f-1e5c-4b7d-9c8d-8e7f8e8f8e91.png" alt="Dashboard" width="200"/>
</p>

### Floor Manager Dashboard
<p align="center">
  <img src="https://user-images.githubusercontent.com/54733222/147480534-7b8d8e8f-1e5c-4b7d-9c8d-8e7f8e8f8e92.png" alt="Floor Manager Dashboard" width="200"/>
  <img src="https://user-images.githubusercontent.com/54733222/147480535-7b8d8e8f-1e5c-4b7d-9c8d-8e7f8e8f8e93.png" alt="Order Management" width="200"/>
</p>

### Worker Interface
<p align="center">
  <img src="https://user-images.githubusercontent.com/54733222/147480536-7b8d8e8f-1e5c-4b7d-9c8d-8e7f8e8f8e94.png" alt="Worker Screen" width="200"/>
  <img src="https://user-images.githubusercontent.com/54733222/147480537-7b8d8e8f-1e5c-4b7d-9c8d-8e7f8e8f8e95.png" alt="QR Scanner" width="200"/>
</p>

### Cutter Operations
<p align="center">
  <img src="https://user-images.githubusercontent.com/54733222/147480538-7b8d8e8f-1e5c-4b7d-9c8d-8e7f8e8f8e96.png" alt="Cutter Screen" width="200"/>
  <img src="https://user-images.githubusercontent.com/54733222/147480539-7b8d8e8f-1e5c-4b7d-9c8d-8e7f8e8f8e97.png" alt="Cutting Dashboard" width="200"/>
</p>

### Dark Mode Support
<p align="center">
  <img src="https://user-images.githubusercontent.com/54733222/147480540-7b8d8e8f-1e5c-4b7d-9c8d-8e7f8e8f8e98.png" alt="Dark Mode Dashboard" width="200"/>
  <img src="https://user-images.githubusercontent.com/54733222/147480541-7b8d8e8f-1e5c-4b7d-9c8d-8e7f8e8f8e99.png" alt="Dark Mode Settings" width="200"/>
</p>

## 🛠️ Installation

### Prerequisites
- Flutter SDK (3.0+)
- Dart SDK (2.17+)
- Java JDK (11+)
- MySQL (8.0+)
- Android Studio / VS Code
- Node.js (for some development tools)

### Backend Setup

1. Clone the repository:
```bash
git clone https://github.com/yourusername/smo-system.git
cd smo-system/smo_springboot
```

2. Configure MySQL database:
```sql
CREATE DATABASE smo;
-- Import the provided SQL dump file
```

3. Update `application.properties` with your database credentials:
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/smo
spring.datasource.username=your_username
spring.datasource.password=your_password
```

4. Run the Spring Boot application:
```bash
./mvnw spring-boot:run
# or on Windows
mvnw.cmd spring-boot:run
```

### Frontend Setup

1. Navigate to the Flutter project:
```bash
cd ../smo_flutter
```

2. Install dependencies:
```bash
flutter pub get
```

3. Update the backend URL in `lib/app_config.dart`:
```dart
const String baseUrl = 'http://localhost:8080'; // For emulator
// const String baseUrl = 'http://10.0.2.2:8080'; // For Android emulator
// const String baseUrl = 'http://YOUR_IP:8080'; // For physical device
```

4. Run the application:
```bash
flutter run
```

## 📖 Usage

### Authentication
1. Launch the app
2. Enter your credentials:
   - **Floor Manager**: floormanager / password
   - **Worker**: workeremployee / password
   - **Cutter**: cutteremployee / password

### Floor Manager Operations
- Monitor overall production metrics
- View and manage all orders
- Track department performance
- Access detailed analytics

### Worker Operations
- Scan machine and job QR codes
- Submit completed bundles
- Track personal productivity

### Cutter Operations
- Manage cutting tasks
- Record material usage
- Track cutting efficiency

## 📚 Documentation

Explore our comprehensive documentation to understand the system better:

- [Architecture Documentation](docs/ARCHITECTURE.md) - Detailed system architecture and design
- [API Documentation](docs/API_DOCUMENTATION.md) - Complete API reference and endpoints
- [Deployment Guide](docs/DEPLOYMENT_GUIDE.md) - Step-by-step deployment instructions
- [User Guide](docs/USER_GUIDE.md) - Comprehensive user manual
- [Contributing Guide](docs/CONTRIBUTING.md) - Guidelines for contributing to the project

## 🗃️ Database Schema

```mermaid
erDiagram
    EMPLOYEE ||--o{ ORDER : "creates"
    EMPLOYEE ||--o{ CUTTING : "performs"
    EMPLOYEE ||--o{ BUNDLE : "processes"
    ORDER ||--o{ BUNDLE : "contains"
    CUTTING ||--o{ BUNDLE : "produces"
    
    EMPLOYEE {
        int employee_id PK
        string name
        string role
        string login_id
        string password
    }
    
    ORDER {
        int order_id PK
        string customer_name
        string style
        int quantity
        date deadline
        string status
        int progress
    }
    
    CUTTING {
        int cutting_id PK
        string qr_id
        string type
        string size
        int quantity
        datetime timestamp
    }
    
    BUNDLE {
        int bundle_id PK
        string machine_qr
        string job_qr
        int quantity
        string employee_name
        datetime timestamp
    }
```

## 🌐 API Endpoints

### Authentication
| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/auth/login` | User login |
| POST | `/api/auth/logout` | User logout |

### Order Management
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/getorders` | Retrieve all orders |
| POST | `/setorders` | Create new order |
| GET | `/getorder/{id}` | Get order by ID |
| PUT | `/updateorder/{id}` | Update order status |

### Worker Operations
| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/performbundle` | Submit completed bundle |
| GET | `/getworkerperformance` | Get worker metrics |

### Cutting Operations
| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/setbundle` | Record cutting details |
| GET | `/getcuttingperformance` | Get cutting metrics |

## 🤝 Contributing

Contributions are welcome! Here's how you can contribute:

1. Fork the repository
2. Create a feature branch: `git checkout -b feature-name`
3. Commit your changes: `git commit -am 'Add new feature'`
4. Push to the branch: `git push origin feature-name`
5. Create a pull request

### Development Guidelines
- Follow Flutter's style guide
- Write meaningful commit messages
- Add tests for new features
- Update documentation as needed

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgements

- [Flutter](https://flutter.dev/) - UI toolkit
- [Spring Boot](https://spring.io/projects/spring-boot) - Backend framework
- [MySQL](https://www.mysql.com/) - Database system
- Icons by [Material Design Icons](https://materialdesignicons.com/)

---

<p align="center">
  Made with ❤️ for the textile manufacturing industry
</p>