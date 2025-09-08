#!/bin/bash

# Run Auth Service Script
echo "🔐 Starting Auth Service..."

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

# Stop and remove existing auth service container if it exists
echo "🧹 Cleaning up existing Auth Service container..."
docker stop hospital-auth-service 2>/dev/null || true
docker rm hospital-auth-service 2>/dev/null || true

# Build and start Auth Service
echo "🔨 Building Auth Service Docker image..."
docker build -t hsptl_mgmt-auth-service ./backend/auth-service

echo "🚀 Starting Auth Service container..."
docker run -d \
    --name hospital-auth-service \
    --network hsptl_mgmt_hospital-network \
    -e SPRING_PROFILES_ACTIVE=docker \
    -p 8085:8085 \
    hsptl_mgmt-auth-service

# Wait for service to be ready
echo "⏳ Waiting for Auth Service to be ready..."
sleep 20

# Check if Auth Service is running
if docker ps | grep -q hospital-auth-service; then
    echo "✅ Auth Service is running successfully!"
    echo "🌐 API Endpoint: http://localhost:8085"
    echo "🔐 Auth Endpoints:"
    echo "   - Signup: http://localhost:8085/api/auth/signup"
    echo "   - Login: http://localhost:8085/api/auth/signin"
    echo "   - Logout: http://localhost:8085/api/auth/signout"
else
    echo "❌ Auth Service failed to start!"
    echo "📋 Check logs: docker logs hospital-auth-service"
    exit 1
fi

echo "🎉 Auth Service setup completed!"
