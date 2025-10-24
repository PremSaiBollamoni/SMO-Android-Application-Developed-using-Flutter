# Makefile for SMO System
# Useful commands for development and deployment

# Variables
FLUTTER_DIR = smo_flutter
SPRING_DIR = smo_springboot
DOCS_DIR = docs
SCRIPTS_DIR = scripts

# Default target
.PHONY: help
help:
	@echo "SMO System Makefile"
	@echo "=================="
	@echo "Available commands:"
	@echo "  setup          - Setup development environment"
	@echo "  flutter-deps   - Install Flutter dependencies"
	@echo "  flutter-run    - Run Flutter application"
	@echo "  flutter-build  - Build Flutter application"
	@echo "  spring-run     - Run Spring Boot backend"
	@echo "  spring-build   - Build Spring Boot JAR"
	@echo "  test           - Run all tests"
	@echo "  clean          - Clean build artifacts"
	@echo "  docs           - Generate documentation"
	@echo "  help           - Show this help message"

# Setup development environment
.PHONY: setup
setup:
	@echo "Setting up development environment..."
	@if [ -f "$(SCRIPTS_DIR)/setup.sh" ]; then \
		bash $(SCRIPTS_DIR)/setup.sh; \
	elif [ -f "$(SCRIPTS_DIR)/setup.bat" ]; then \
		cmd /c $(SCRIPTS_DIR)/setup.bat; \
	else \
		echo "Setup script not found"; \
	fi

# Flutter commands
.PHONY: flutter-deps
flutter-deps:
	@echo "Installing Flutter dependencies..."
	cd $(FLUTTER_DIR) && flutter pub get

.PHONY: flutter-run
flutter-run: flutter-deps
	@echo "Running Flutter application..."
	cd $(FLUTTER_DIR) && flutter run

.PHONY: flutter-build
flutter-build: flutter-deps
	@echo "Building Flutter application..."
	cd $(FLUTTER_DIR) && flutter build

# Spring Boot commands
.PHONY: spring-run
spring-run:
	@echo "Running Spring Boot backend..."
	cd $(SPRING_DIR) && ./mvnw spring-boot:run

.PHONY: spring-build
spring-build:
	@echo "Building Spring Boot application..."
	cd $(SPRING_DIR) && ./mvnw clean package

# Testing
.PHONY: test
test:
	@echo "Running all tests..."
	cd $(FLUTTER_DIR) && flutter test
	cd $(SPRING_DIR) && ./mvnw test

# Clean build artifacts
.PHONY: clean
clean:
	@echo "Cleaning build artifacts..."
	cd $(FLUTTER_DIR) && flutter clean
	cd $(SPRING_DIR) && ./mvnw clean
	rm -rf $(FLUTTER_DIR)/build
	rm -rf $(SPRING_DIR)/target

# Documentation
.PHONY: docs
docs:
	@echo "Generating documentation..."
	@echo "Documentation is available in the $(DOCS_DIR) directory"

# Database setup
.PHONY: db-setup
db-setup:
	@echo "Setting up database..."
	@echo "Please ensure MySQL is running and create the database:"
	@echo "CREATE DATABASE smo;"
	@echo ""
	@echo "Import the SQL dump file if available:"
	@echo "mysql -u username -p smo < dump.sql"

# Install everything
.PHONY: install
install: flutter-deps
	@echo "Installing all dependencies..."
	cd $(SPRING_DIR) && ./mvnw install

# Run both frontend and backend
.PHONY: run-all
run-all:
	@echo "Starting both frontend and backend..."
	@echo "Start backend in one terminal: make spring-run"
	@echo "Start frontend in another terminal: make flutter-run"