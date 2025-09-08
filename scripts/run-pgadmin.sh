#!/bin/bash

# Run pgAdmin Script
echo "🗄️ Starting pgAdmin..."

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

# Stop and remove existing pgadmin container if it exists
echo "🧹 Cleaning up existing pgAdmin container..."
docker stop hospital-pgadmin 2>/dev/null || true
docker rm hospital-pgadmin 2>/dev/null || true

# Start pgAdmin container
echo "🚀 Starting pgAdmin container..."
docker run -d \
    --name hospital-pgadmin \
    --network hsptl_mgmt_hospital-network \
    -e PGADMIN_DEFAULT_EMAIL=admin@hospital.com \
    -e PGADMIN_DEFAULT_PASSWORD=admin123 \
    -p 5050:80 \
    dpage/pgadmin4:latest

# Wait for pgAdmin to be ready
echo "⏳ Waiting for pgAdmin to be ready..."
sleep 10

# Check if pgAdmin is running
if docker ps | grep -q hospital-pgadmin; then
    echo "✅ pgAdmin is running successfully!"
    echo "🌐 pgAdmin Web Interface: http://localhost:5050"
    echo "📧 Email: admin@hospital.com"
    echo "🔑 Password: admin123"
    echo ""
    echo "📋 Database Connection Details:"
    echo "   - Host: hospital-postgres"
    echo "   - Port: 5432"
    echo "   - Database: hospital_db"
    echo "   - Username: hospital_user"
    echo "   - Password: hospital_password"
else
    echo "❌ pgAdmin failed to start!"
    echo "📋 Check logs: docker logs hospital-pgadmin"
    exit 1
fi

echo "🎉 pgAdmin setup completed!"
