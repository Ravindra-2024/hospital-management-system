#!/bin/bash

# Run Patient Service Script
echo "🏥 Starting Patient Service..."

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

# Stop and remove existing patient service container if it exists
echo "🧹 Cleaning up existing Patient Service container..."
docker stop hospital-patient-service 2>/dev/null || true
docker rm hospital-patient-service 2>/dev/null || true

# Build and start Patient Service
echo "🔨 Building Patient Service Docker image..."
docker build -t hsptl_mgmt-patient-service ./backend/patient-service

echo "🚀 Starting Patient Service container..."
docker run -d \
    --name hospital-patient-service \
    --network hsptl_mgmt_hospital-network \
    -e SPRING_PROFILES_ACTIVE=docker \
    -p 8082:8082 \
    hsptl_mgmt-patient-service

# Wait for service to be ready
echo "⏳ Waiting for Patient Service to be ready..."
sleep 20

# Check if Patient Service is running
if docker ps | grep -q hospital-patient-service; then
    echo "✅ Patient Service is running successfully!"
    echo "🌐 API Endpoint: http://localhost:8082"
    echo "📋 API Docs: http://localhost:8082/api/patients"
else
    echo "❌ Patient Service failed to start!"
    echo "📋 Check logs: docker logs hospital-patient-service"
    exit 1
fi

echo "🎉 Patient Service setup completed!"
