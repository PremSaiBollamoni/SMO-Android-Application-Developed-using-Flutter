# Changelog

All notable changes to the SMO (Sewing Machine Operations) System will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2025-10-24

### Added
- Complete Flutter frontend application with role-based access control
- Spring Boot backend with RESTful APIs
- MySQL database integration
- Login authentication system with session management
- Floor Manager dashboard with order tracking and analytics
- Worker interface with QR code scanning for bundle processing
- Cutter operations module for cutting task management
- Custom drawer navigation component
- Profile management screens
- Settings page with dark mode support
- Order management system with CRUD operations
- QR code scanning functionality using mobile_scanner package
- Dark mode implementation across all screens
- Session persistence to prevent unwanted logouts
- Comprehensive error handling and user feedback system

### Changed
- Enhanced UI/UX with Material Design principles
- Improved text visibility in dark mode across all screens
- Updated all text elements to use theme-aware colors
- Fixed card decorations to properly adapt to dark mode
- Enhanced custom painters to support dark mode
- Improved form validation and user input handling
- Optimized API communication between frontend and backend
- Enhanced dashboard visualizations with proper color schemes

### Fixed
- Text visibility issues in dark mode
- Session management to persist user login state
- Port conflict issues with backend server
- Firewall connectivity issues for physical device testing
- UI inconsistencies across different screen sizes
- Color contrast issues for better accessibility

### Security
- Implemented secure authentication mechanism
- Added CORS configuration for frontend-backend communication
- Protected sensitive API endpoints
- Used prepared statements to prevent SQL injection

## [0.1.0] - 2025-10-20

### Added
- Initial project structure
- Basic Flutter application setup
- Spring Boot backend foundation
- Database schema design
- Core API endpoints
- Login screen implementation
- Basic order management functionality