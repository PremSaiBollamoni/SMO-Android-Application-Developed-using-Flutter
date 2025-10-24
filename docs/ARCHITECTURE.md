# System Architecture

## Overview

The SMO (Sewing Machine Operations) System follows a client-server architecture with a Flutter frontend and Spring Boot backend. This document provides a comprehensive overview of the system architecture, components, and data flow.

## High-Level Architecture

```mermaid
graph TD
    A[Flutter Mobile App] --> B{REST API}
    B --> C[Spring Boot Backend]
    C --> D[(MySQL Database)]
    
    subgraph Client
        A
    end
    
    subgraph Server
        B
        C
    end
    
    subgraph Data
        D
    end
    
    E[QR Scanner] --> A
    F[Admin Dashboard] --> C
```

## Frontend Architecture (Flutter)

### Folder Structure
```
lib/
├── models.dart              # Data models
├── app_config.dart          # Configuration settings
├── app_theme.dart           # Theme and styling
├── login_screen.dart        # Authentication UI
├── custom_drawer.dart       # Navigation component
├── floor_manager_screen.dart # Floor manager main screen
├── worker_screen.dart       # Worker operations UI
├── cutter_screen.dart       # Cutter operations UI
├── qr_scanner_screen.dart   # QR scanning functionality
├── add_order_screen.dart    # Order creation UI
├── order_details_screen.dart # Order details and dashboards
├── order_card.dart          # Order list item component
├── profile_page.dart        # User profile management
├── settings_page.dart       # Application settings
├── floor_manager_dashboard.dart # Floor manager analytics
├── worker_dashboard.dart    # Worker performance dashboard
├── cutter_dashboard.dart    # Cutter performance dashboard
└── main.dart                # Application entry point
```

### Key Components

#### 1. State Management
- Theme switching (light/dark mode)
- User session persistence
- Role-based navigation
- Form state management

#### 2. UI Components
- Custom Drawer: Unified navigation across roles
- Dashboards: Role-specific analytics and metrics
- Forms: Data input and validation
- Cards: Information display components
- Charts: Data visualization

#### 3. Services
- HTTP Client: API communication
- Shared Preferences: Local data storage
- QR Scanner: Barcode scanning functionality

## Backend Architecture (Spring Boot)

### Folder Structure
```
src/main/java/com/example/smo/
├── controller/              # REST API endpoints
├── model/                   # Data models and entities
├── repository/              # Database access layer
├── service/                 # Business logic
└── SmoApplication.java      # Application entry point
```

### Key Components

#### 1. Controllers
- AuthController: Authentication and authorization
- OrderController: Order management operations
- EmployeeController: Employee data management
- CuttingController: Cutting operations
- BundleController: Bundle processing

#### 2. Models
- Employee: User information and roles
- Order: Production order details
- Cutting: Cutting operation records
- Bundle: Bundle processing records

#### 3. Services
- AuthService: Authentication logic
- OrderService: Order business logic
- EmployeeService: Employee management
- CuttingService: Cutting operations logic
- BundleService: Bundle processing logic

#### 4. Repositories
- EmployeeRepository: Employee data access
- OrderRepository: Order data access
- CuttingRepository: Cutting data access
- BundleRepository: Bundle data access

## Database Design

### Entity Relationship Diagram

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

## Data Flow

### 1. Authentication Flow
```mermaid
sequenceDiagram
    participant User
    participant FlutterApp
    participant SpringBoot
    participant MySQL
    
    User->>FlutterApp: Enter credentials
    FlutterApp->>SpringBoot: POST /api/auth/login
    SpringBoot->>MySQL: Validate credentials
    MySQL-->>SpringBoot: Return user data
    SpringBoot-->>FlutterApp: Return JWT/access token
    FlutterApp->>User: Navigate to dashboard
```

### 2. Order Management Flow
```mermaid
sequenceDiagram
    participant FM
    participant FlutterApp
    participant SpringBoot
    participant MySQL
    
    FM->>FlutterApp: Request orders
    FlutterApp->>SpringBoot: GET /getorders
    SpringBoot->>MySQL: Query orders
    MySQL-->>SpringBoot: Return orders
    SpringBoot-->>FlutterApp: Return JSON
    FlutterApp->>FM: Display orders
```

### 3. Bundle Processing Flow
```mermaid
sequenceDiagram
    participant Worker
    participant FlutterApp
    participant SpringBoot
    participant MySQL
    
    Worker->>FlutterApp: Scan QR codes
    FlutterApp->>SpringBoot: POST /performbundle
    SpringBoot->>MySQL: Save bundle record
    MySQL-->>SpringBoot: Confirm save
    SpringBoot-->>FlutterApp: Return success
    FlutterApp->>Worker: Show confirmation
```

## Security

### Authentication
- Session-based authentication
- Role-based access control
- Password encryption
- Secure token management

### API Security
- CORS configuration
- Input validation
- SQL injection prevention
- Rate limiting

## Performance Considerations

### Frontend
- Lazy loading for lists
- Image optimization
- Efficient state management
- Caching strategies

### Backend
- Database indexing
- Connection pooling
- Query optimization
- Caching mechanisms

## Scalability

### Horizontal Scaling
- Load balancing
- Database replication
- Microservices architecture (future)

### Vertical Scaling
- Database optimization
- Memory management
- CPU utilization

## Deployment

### Development
- Local development environment
- Emulator testing
- Physical device testing

### Production
- Docker containerization (planned)
- Cloud deployment (planned)
- CI/CD pipeline (planned)