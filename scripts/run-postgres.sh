#!/bin/bash

# Run PostgreSQL Database Script
echo "🐘 Starting PostgreSQL Database..."

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker first."
    exit 1
fi

# Create Docker network if it doesn't exist
echo "🌐 Creating Docker network..."
docker network create hsptl_mgmt_hospital-network 2>/dev/null || echo "Network already exists"

# Stop and remove existing postgres container if it exists
echo "🧹 Cleaning up existing PostgreSQL container..."
docker stop hospital-postgres 2>/dev/null || true
docker rm hospital-postgres 2>/dev/null || true

# Start PostgreSQL container
echo "🚀 Starting PostgreSQL container..."
docker run -d \
    --name hospital-postgres \
    --network hsptl_mgmt_hospital-network \
    -e POSTGRES_DB=hospital_db \
    -e POSTGRES_USER=hospital_user \
    -e POSTGRES_PASSWORD=hospital_password \
    -p 5432:5432 \
    postgres:15-alpine

# Wait for PostgreSQL to be ready
echo "⏳ Waiting for PostgreSQL to be ready..."
sleep 10

# Check if PostgreSQL is running
if docker ps | grep -q hospital-postgres; then
    echo "✅ PostgreSQL is running successfully!"
    echo "📊 Database: hospital_db"
    echo "👤 User: hospital_user"
    echo "🔑 Password: hospital_password"
    echo "🌐 Port: 5432"
    echo "🔗 Connection: localhost:5432"
else
    echo "❌ PostgreSQL failed to start!"
    exit 1
fi

echo "🎉 PostgreSQL setup completed!"
