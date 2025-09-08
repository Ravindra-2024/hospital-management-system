#!/bin/bash

# Build Doctor Service Script
echo "🔧 Building Doctor Service..."

# Navigate to doctor service directory
cd backend/doctor-service

# Clean and build the service
echo "📦 Cleaning and building Doctor Service..."
mvn clean package -DskipTests

# Check if build was successful
if [ $? -eq 0 ]; then
    echo "✅ Doctor Service built successfully!"
    echo "📁 JAR file location: backend/doctor-service/target/doctor-service-1.0.0.jar"
else
    echo "❌ Doctor Service build failed!"
    exit 1
fi

# Return to project root
cd ../..

echo "🎉 Doctor Service build completed!"
