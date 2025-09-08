#!/bin/bash

# Build Appointment Service Script
echo "🔧 Building Appointment Service..."

# Navigate to appointment service directory
cd backend/appointment-service

# Clean and build the service
echo "📦 Cleaning and building Appointment Service..."
mvn clean package -DskipTests

# Check if build was successful
if [ $? -eq 0 ]; then
    echo "✅ Appointment Service built successfully!"
    echo "📁 JAR file location: backend/appointment-service/target/appointment-service-1.0.0.jar"
else
    echo "❌ Appointment Service build failed!"
    exit 1
fi

# Return to project root
cd ../..

echo "🎉 Appointment Service build completed!"
