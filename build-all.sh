#!/bin/bash

echo "🏥 Building Hospital Management System - Microservices"
echo "=================================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

# Check if Maven is installed
if ! command -v mvn &> /dev/null; then
    print_error "Maven is not installed. Please install Maven first."
    exit 1
fi

# Check if Java 21 is available
if ! java -version 2>&1 | grep -q "21"; then
    print_warning "Java 21 is not detected. Please ensure JDK 21 is installed."
fi

# Array of services to build
services=(
    "discovery-service"
    "api-gateway"
    "doctor-service"
    "patient-service"
    "appointment-service"
    "web-ui-service"
)

# Build each service
for service in "${services[@]}"; do
    print_status "Building $service..."
    
    cd "backend/$service"
    
    if [ -f "pom.xml" ]; then
        if mvn clean package -DskipTests; then
            print_status "$service built successfully ✅"
        else
            print_error "Failed to build $service ❌"
            exit 1
        fi
    else
        print_error "pom.xml not found in backend/$service"
        exit 1
    fi
    
    cd ../..
done

print_status "All services built successfully! 🎉"
print_status "You can now run: docker-compose up -d"
