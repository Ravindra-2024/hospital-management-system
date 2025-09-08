#!/bin/bash

# Run API Gateway Script
echo "🌐 Starting API Gateway..."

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

# Stop and remove existing api gateway container if it exists
echo "🧹 Cleaning up existing API Gateway container..."
docker stop hospital-api-gateway 2>/dev/null || true
docker rm hospital-api-gateway 2>/dev/null || true

# Build and start API Gateway
echo "🔨 Building API Gateway Docker image..."
docker build -t hsptl_mgmt-api-gateway ./backend/api-gateway

echo "🚀 Starting API Gateway container..."
docker run -d \
    --name hospital-api-gateway \
    --network hsptl_mgmt_hospital-network \
    -e SPRING_PROFILES_ACTIVE=docker \
    -p 8080:8080 \
    hsptl_mgmt-api-gateway

# Wait for service to be ready
echo "⏳ Waiting for API Gateway to be ready..."
sleep 20

# Check if API Gateway is running
if docker ps | grep -q hospital-api-gateway; then
    echo "✅ API Gateway is running successfully!"
    echo "🌐 Gateway Endpoint: http://localhost:8080"
    echo "🔗 Service Routes:"
    echo "   - Doctors: http://localhost:8080/api/doctors"
    echo "   - Patients: http://localhost:8080/api/patients"
    echo "   - Appointments: http://localhost:8080/api/appointments"
    echo "   - Auth: http://localhost:8080/api/auth"
else
    echo "❌ API Gateway failed to start!"
    echo "📋 Check logs: docker logs hospital-api-gateway"
    exit 1
fi

echo "🎉 API Gateway setup completed!"
