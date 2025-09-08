#!/bin/bash

# Run Web UI Service Script
echo "🖥️ Starting Web UI Service..."

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker first."
    exit 1
fi

# Check if Discovery Service is running
if ! docker ps | grep -q hospital-discovery-service; then
    echo "❌ Discovery Service is not running. Please start Discovery Service first."
    echo "💡 Run: ./scripts/run-discovery-service.sh"
    exit 1
fi

# Stop and remove existing web ui service container if it exists
echo "🧹 Cleaning up existing Web UI Service container..."
docker stop hospital-web-ui-service 2>/dev/null || true
docker rm hospital-web-ui-service 2>/dev/null || true

# Build and start Web UI Service
echo "🔨 Building Web UI Service Docker image..."
docker build -t hsptl_mgmt-web-ui-service ./backend/web-ui-service

echo "🚀 Starting Web UI Service container..."
docker run -d \
    --name hospital-web-ui-service \
    --network hsptl_mgmt_hospital-network \
    -e SPRING_PROFILES_ACTIVE=docker \
    -p 8084:8084 \
    hsptl_mgmt-web-ui-service

# Wait for service to be ready
echo "⏳ Waiting for Web UI Service to be ready..."
sleep 20

# Check if Web UI Service is running
if docker ps | grep -q hospital-web-ui-service; then
    echo "✅ Web UI Service is running successfully!"
    echo "🌐 Web Application: http://localhost:8084"
    echo "📋 Available Pages:"
    echo "   - Home: http://localhost:8084/web-ui/"
    echo "   - Login: http://localhost:8084/web-ui/login"
    echo "   - Signup: http://localhost:8084/web-ui/signup"
    echo "   - Dashboard: http://localhost:8084/web-ui/dashboard"
    echo "   - Doctors: http://localhost:8084/web-ui/doctors"
    echo "   - Patients: http://localhost:8084/web-ui/patients"
    echo "   - Appointments: http://localhost:8084/web-ui/appointments"
else
    echo "❌ Web UI Service failed to start!"
    echo "📋 Check logs: docker logs hospital-web-ui-service"
    exit 1
fi

echo "🎉 Web UI Service setup completed!"
