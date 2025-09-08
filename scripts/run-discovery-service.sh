#!/bin/bash

# Run Discovery Service Script
echo "🔍 Starting Discovery Service..."

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker first."
    exit 1
fi

# Check if PostgreSQL is running
if ! docker ps | grep -q hospital-postgres; then
    echo "❌ PostgreSQL is not running. Please start PostgreSQL first."
    echo "💡 Run: ./scripts/run-postgres.sh"
    exit 1
fi

# Stop and remove existing discovery service container if it exists
echo "🧹 Cleaning up existing Discovery Service container..."
docker stop hospital-discovery-service 2>/dev/null || true
docker rm hospital-discovery-service 2>/dev/null || true

# Build and start Discovery Service
echo "🔨 Building Discovery Service Docker image..."
docker build -t hsptl_mgmt-discovery-service ./backend/discovery-service

echo "🚀 Starting Discovery Service container..."
docker run -d \
    --name hospital-discovery-service \
    --network hsptl_mgmt_hospital-network \
    -e SPRING_PROFILES_ACTIVE=docker \
    -p 8761:8761 \
    hsptl_mgmt-discovery-service

# Wait for service to be ready
echo "⏳ Waiting for Discovery Service to be ready..."
sleep 15

# Check if Discovery Service is running
if docker ps | grep -q hospital-discovery-service; then
    echo "✅ Discovery Service is running successfully!"
    echo "🌐 Eureka Dashboard: http://localhost:8761"
    echo "🔗 Service Registry: http://localhost:8761/eureka/"
else
    echo "❌ Discovery Service failed to start!"
    echo "📋 Check logs: docker logs hospital-discovery-service"
    exit 1
fi

echo "🎉 Discovery Service setup completed!"
