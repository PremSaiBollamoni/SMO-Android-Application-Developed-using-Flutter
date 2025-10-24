# Deployment Guide

This guide provides step-by-step instructions for deploying the SMO (Sewing Machine Operations) System in different environments.

## Prerequisites

Before deploying the SMO System, ensure you have the following installed:

1. **Java JDK 11 or higher**
2. **MySQL 8.0 or higher**
3. **Flutter SDK 3.0 or higher**
4. **Dart SDK 2.17 or higher**
5. **Node.js and npm** (for some development tools)
6. **Git** (for version control)

## Development Environment Setup

### 1. Clone the Repository

```bash
git clone https://github.com/yourusername/smo-system.git
cd smo-system
```

### 2. Database Setup

#### Install MySQL
If you don't have MySQL installed, download and install it from the [official website](https://dev.mysql.com/downloads/mysql/).

#### Create Database
```sql
CREATE DATABASE smo;
```

#### Import Database Schema
If you have a SQL dump file, import it:
```bash
mysql -u your_username -p smo < path/to/your/dump.sql
```

### 3. Backend Configuration

#### Navigate to Backend Directory
```bash
cd smo_springboot
```

#### Configure Database Connection
Update `src/main/resources/application.properties`:
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/smo
spring.datasource.username=your_username
spring.datasource.password=your_password
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

# JPA/Hibernate properties
spring.jpa.database-platform=org.hibernate.dialect.MySQL8Dialect
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
```

#### Run Backend Server
```bash
# Using Maven wrapper
./mvnw spring-boot:run

# On Windows
mvnw.cmd spring-boot:run
```

The backend server will start on `http://localhost:8080`.

### 4. Frontend Configuration

#### Navigate to Frontend Directory
```bash
cd ../smo_flutter
```

#### Install Dependencies
```bash
flutter pub get
```

#### Configure Backend URL
Update `lib/app_config.dart`:
```dart
// For emulator
const String baseUrl = 'http://localhost:8080';

// For Android emulator
// const String baseUrl = 'http://10.0.2.2:8080';

// For physical device (replace with your computer's IP)
// const String baseUrl = 'http://YOUR_COMPUTER_IP:8080';
```

#### Run Frontend Application
```bash
flutter run
```

## Production Deployment

### Backend Deployment

#### 1. Build JAR File
```bash
cd smo_springboot
./mvnw clean package
```

This will create a JAR file in the `target` directory.

#### 2. Run in Production Mode
```bash
java -jar target/smo-0.0.1-SNAPSHOT.jar
```

#### 3. Environment-Specific Configuration
Create `application-prod.properties`:
```properties
spring.datasource.url=jdbc:mysql://your-production-db-host:3306/smo
spring.datasource.username=your_production_username
spring.datasource.password=your_production_password
spring.jpa.hibernate.ddl-auto=validate
```

Run with production profile:
```bash
java -jar -Dspring.profiles.active=prod target/smo-0.0.1-SNAPSHOT.jar
```

### Frontend Deployment

#### 1. Build Release APK (Android)
```bash
cd smo_flutter
flutter build apk --release
```

The APK will be located at `build/app/outputs/flutter-apk/app-release.apk`.

#### 2. Build for Web
```bash
flutter build web
```

The web build will be in `build/web`.

#### 3. Build for Desktop (if needed)
```bash
flutter build windows
# or
flutter build linux
# or
flutter build macos
```

## Docker Deployment (Planned)

A Docker deployment option is planned for future releases. The setup will include:

### Docker Compose Configuration
```yaml
version: '3.8'
services:
  mysql:
    image: mysql:8.0
    environment:
      MYSQL_ROOT_PASSWORD: rootpassword
      MYSQL_DATABASE: smo
      MYSQL_USER: smo_user
      MYSQL_PASSWORD: smo_password
    ports:
      - "3306:3306"
    volumes:
      - mysql_data:/var/lib/mysql

  backend:
    build: ./smo_springboot
    ports:
      - "8080:8080"
    environment:
      SPRING_DATASOURCE_URL: jdbc:mysql://mysql:3306/smo
      SPRING_DATASOURCE_USERNAME: smo_user
      SPRING_DATASOURCE_PASSWORD: smo_password
    depends_on:
      - mysql

  frontend:
    build: ./smo_flutter
    ports:
      - "80:80"
    depends_on:
      - backend

volumes:
  mysql_data:
```

## Cloud Deployment

### AWS Deployment

#### 1. RDS Database Setup
- Create MySQL RDS instance
- Configure security groups to allow access

#### 2. EC2 Instance for Backend
- Launch EC2 instance
- Install Java and dependencies
- Deploy JAR file
- Configure reverse proxy (Nginx)

#### 3. S3 for Frontend
- Build Flutter web app
- Upload to S3 bucket
- Configure as static website

### Azure Deployment

#### 1. Azure Database for MySQL
- Create MySQL database service
- Configure firewall rules

#### 2. Azure App Service for Backend
- Create App Service
- Deploy JAR file
- Configure application settings

#### 3. Azure Storage for Frontend
- Create storage account
- Enable static website hosting
- Upload Flutter web build

### Google Cloud Deployment

#### 1. Cloud SQL for MySQL
- Create MySQL instance
- Configure connections

#### 2. Compute Engine for Backend
- Create VM instance
- Deploy application
- Configure load balancing

#### 3. Cloud Storage for Frontend
- Create storage bucket
- Upload web build
- Configure CDN

## Environment Variables

### Backend Environment Variables
```properties
# Database Configuration
DB_HOST=localhost
DB_PORT=3306
DB_NAME=smo
DB_USERNAME=your_username
DB_PASSWORD=your_password

# Server Configuration
SERVER_PORT=8080

# Security
JWT_SECRET=your_jwt_secret
```

### Frontend Environment Variables
```dart
// lib/app_config.dart
const String baseUrl = String.fromEnvironment('BASE_URL', defaultValue: 'http://localhost:8080');
const String apiVersion = String.fromEnvironment('API_VERSION', defaultValue: 'v1');
```

## Monitoring and Logging

### Backend Monitoring
- Spring Boot Actuator endpoints
- Custom health checks
- Performance metrics

### Frontend Monitoring
- Error tracking
- Performance monitoring
- User analytics

### Log Configuration
```properties
# application.properties
logging.level.com.example.smo=INFO
logging.file.name=logs/smo.log
logging.logback.rollingpolicy.max-file-size=10MB
logging.logback.rollingpolicy.total-size-cap=1GB
```

## Backup and Recovery

### Database Backup
```bash
# Full backup
mysqldump -u username -p smo > smo_backup_$(date +%Y%m%d).sql

# Incremental backup (using binary logs)
mysqlbinlog --start-datetime="2025-10-24 00:00:00" mysql-bin.000001 > incremental_backup.sql
```

### Application Backup
- Git repository
- Configuration files
- Build artifacts

### Recovery Procedures
1. Restore database from backup
2. Deploy application version
3. Restore configuration files
4. Validate system functionality

## Troubleshooting

### Common Issues

#### 1. Database Connection Failed
- Check database credentials
- Verify MySQL service is running
- Check firewall settings

#### 2. API Endpoints Not Accessible
- Verify backend server is running
- Check CORS configuration
- Validate endpoint URLs

#### 3. Flutter Build Errors
- Run `flutter pub get`
- Check Flutter SDK version
- Clear build cache: `flutter clean`

#### 4. Performance Issues
- Check database indexing
- Optimize queries
- Monitor resource usage

### Logs Location
- Backend: `logs/smo.log`
- Frontend: Console logs in development tools

## Security Considerations

### Production Security
- Use HTTPS
- Implement proper authentication
- Regular security updates
- Input validation
- SQL injection prevention

### Network Security
- Firewall configuration
- Secure database connections
- API rate limiting
- DDoS protection

## Maintenance

### Regular Tasks
- Database optimization
- Log rotation
- Security updates
- Performance monitoring

### Version Updates
- Backup before updating
- Test in staging environment
- Rollback plan
- Update documentation

## Support

For deployment issues, contact:
- Email: support@smo-system.com
- Phone: +1 (555) 123-4567
- Documentation: https://github.com/yourusername/smo-system/docs