#!/bin/bash

# Run Doctor Service Script
echo "👨‍⚕️ Starting Doctor Service..."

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

# Stop and remove existing doctor service container if it exists
echo "🧹 Cleaning up existing Doctor Service container..."
docker stop hospital-doctor-service 2>/dev/null || true
docker rm hospital-doctor-service 2>/dev/null || true

# Build and start Doctor Service
echo "🔨 Building Doctor Service Docker image..."
docker build -t hsptl_mgmt-doctor-service ./backend/doctor-service

echo "🚀 Starting Doctor Service container..."
docker run -d \
    --name hospital-doctor-service \
    --network hsptl_mgmt_hospital-network \
    -e SPRING_PROFILES_ACTIVE=docker \
    -p 8081:8081 \
    hsptl_mgmt-doctor-service

# Wait for service to be ready
echo "⏳ Waiting for Doctor Service to be ready..."
sleep 20

# Check if Doctor Service is running
if docker ps | grep -q hospital-doctor-service; then
    echo "✅ Doctor Service is running successfully!"
    echo "🌐 API Endpoint: http://localhost:8081"
    echo "📋 API Docs: http://localhost:8081/api/doctors"
else
    echo "❌ Doctor Service failed to start!"
    echo "📋 Check logs: docker logs hospital-doctor-service"
    exit 1
fi

echo "🎉 Doctor Service setup completed!"
