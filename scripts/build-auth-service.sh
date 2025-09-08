#!/bin/bash

# Build Auth Service Script
echo "🔧 Building Auth Service..."

# Navigate to auth service directory
cd backend/auth-service

# Clean and build the service
echo "📦 Cleaning and building Auth Service..."
mvn clean package -DskipTests

# Check if build was successful
if [ $? -eq 0 ]; then
    echo "✅ Auth Service built successfully!"
    echo "📁 JAR file location: backend/auth-service/target/auth-service-1.0.0.jar"
else
    echo "❌ Auth Service build failed!"
    exit 1
fi

# Return to project root
cd ../..

echo "🎉 Auth Service build completed!"
