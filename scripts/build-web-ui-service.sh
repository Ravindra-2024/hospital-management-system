#!/bin/bash

# Build Web UI Service Script
echo "🔧 Building Web UI Service..."

# Navigate to web ui service directory
cd backend/web-ui-service

# Clean and build the service
echo "📦 Cleaning and building Web UI Service..."
mvn clean package -DskipTests

# Check if build was successful
if [ $? -eq 0 ]; then
    echo "✅ Web UI Service built successfully!"
    echo "📁 JAR file location: backend/web-ui-service/target/web-ui-service-1.0.0.jar"
else
    echo "❌ Web UI Service build failed!"
    exit 1
fi

# Return to project root
cd ../..

echo "🎉 Web UI Service build completed!"
