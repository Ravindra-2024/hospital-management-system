#!/bin/bash

# Build Discovery Service Script
echo "🔧 Building Discovery Service..."

# Navigate to discovery service directory
cd backend/discovery-service

# Clean and build the service
echo "📦 Cleaning and building Discovery Service..."
mvn clean package -DskipTests

# Check if build was successful
if [ $? -eq 0 ]; then
    echo "✅ Discovery Service built successfully!"
    echo "📁 JAR file location: backend/discovery-service/target/discovery-service-1.0.0.jar"
else
    echo "❌ Discovery Service build failed!"
    exit 1
fi

# Return to project root
cd ../..

echo "🎉 Discovery Service build completed!"
