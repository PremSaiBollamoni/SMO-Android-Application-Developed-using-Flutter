#!/bin/bash

# SMO System Setup Script
# This script helps initialize the development environment

echo "🧵 Setting up SMO System Development Environment"
echo "=============================================="

# Check if required tools are installed
echo "🔍 Checking prerequisites..."

# Check Flutter
if ! command -v flutter &> /dev/null
then
    echo "❌ Flutter is not installed"
    echo "Please install Flutter SDK from https://flutter.dev/docs/get-started/install"
    exit 1
else
    echo "✅ Flutter is installed"
fi

# Check Java
if ! command -v java &> /dev/null
then
    echo "❌ Java is not installed"
    echo "Please install Java JDK 11 or higher"
    exit 1
else
    echo "✅ Java is installed"
fi

# Check MySQL
if ! command -v mysql &> /dev/null
then
    echo "❌ MySQL is not installed"
    echo "Please install MySQL 8.0 or higher"
    exit 1
else
    echo "✅ MySQL is installed"
fi

echo ""
echo "📦 Installing Flutter dependencies..."
cd smo_flutter
flutter pub get
cd ..

echo ""
echo "🔧 Setting up database..."
echo "Please ensure MySQL is running and create the database:"
echo "CREATE DATABASE smo;"
echo ""
echo "Import the SQL dump file if available:"
echo "mysql -u username -p smo < dump.sql"

echo ""
echo "⚙️  Configure backend settings..."
echo "Update smo_springboot/src/main/resources/application.properties with your database credentials"

echo ""
echo "🚀 To run the backend server:"
echo "cd smo_springboot"
echo "./mvnw spring-boot:run"
echo ""
echo "📱 To run the frontend application:"
echo "cd smo_flutter"
echo "flutter run"

echo ""
echo "✅ Setup completed! Refer to README.md for detailed instructions."