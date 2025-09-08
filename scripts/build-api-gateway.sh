#!/bin/bash

# Build API Gateway Script
echo "🔧 Building API Gateway..."

# Navigate to api gateway directory
cd backend/api-gateway

# Clean and build the service
echo "📦 Cleaning and building API Gateway..."
mvn clean package -DskipTests

# Check if build was successful
if [ $? -eq 0 ]; then
    echo "✅ API Gateway built successfully!"
    echo "📁 JAR file location: backend/api-gateway/target/api-gateway-1.0.0.jar"
else
    echo "❌ API Gateway build failed!"
    exit 1
fi

# Return to project root
cd ../..

echo "🎉 API Gateway build completed!"
