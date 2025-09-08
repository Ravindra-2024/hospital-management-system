#!/bin/bash

# Run Appointment Service Script
echo "📅 Starting Appointment Service..."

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

# Stop and remove existing appointment service container if it exists
echo "🧹 Cleaning up existing Appointment Service container..."
docker stop hospital-appointment-service 2>/dev/null || true
docker rm hospital-appointment-service 2>/dev/null || true

# Build and start Appointment Service
echo "🔨 Building Appointment Service Docker image..."
docker build -t hsptl_mgmt-appointment-service ./backend/appointment-service

echo "🚀 Starting Appointment Service container..."
docker run -d \
    --name hospital-appointment-service \
    --network hsptl_mgmt_hospital-network \
    -e SPRING_PROFILES_ACTIVE=docker \
    -p 8083:8083 \
    hsptl_mgmt-appointment-service

# Wait for service to be ready
echo "⏳ Waiting for Appointment Service to be ready..."
sleep 20

# Check if Appointment Service is running
if docker ps | grep -q hospital-appointment-service; then
    echo "✅ Appointment Service is running successfully!"
    echo "🌐 API Endpoint: http://localhost:8083"
    echo "📋 API Docs: http://localhost:8083/api/appointments"
else
    echo "❌ Appointment Service failed to start!"
    echo "📋 Check logs: docker logs hospital-appointment-service"
    exit 1
fi

echo "🎉 Appointment Service setup completed!"
