#!/bin/bash

# Script to run both frontend and backend
# This will run both services in the background

echo "Starting SMO System..."
echo "======================"

# Start backend server
echo "Starting backend server..."
cd smo_springboot
./mvnw spring-boot:run &
BACKEND_PID=$!
cd ..

# Wait a moment for backend to start
sleep 10

# Start frontend application
echo "Starting frontend application..."
cd smo_flutter
flutter run

# Kill backend when frontend is closed
kill $BACKEND_PID

echo ""
echo "Both services have been stopped."