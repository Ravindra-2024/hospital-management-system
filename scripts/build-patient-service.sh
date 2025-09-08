#!/bin/bash

# Build Patient Service Script
echo "🔧 Building Patient Service..."

# Navigate to patient service directory
cd backend/patient-service

# Clean and build the service
echo "📦 Cleaning and building Patient Service..."
mvn clean package -DskipTests

# Check if build was successful
if [ $? -eq 0 ]; then
    echo "✅ Patient Service built successfully!"
    echo "📁 JAR file location: backend/patient-service/target/patient-service-1.0.0.jar"
else
    echo "❌ Patient Service build failed!"
    exit 1
fi

# Return to project root
cd ../..

echo "🎉 Patient Service build completed!"
