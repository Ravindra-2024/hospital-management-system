#!/bin/bash

echo "🏥 Starting Hospital Management System"
echo "====================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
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

print_header() {
    echo -e "${BLUE}[HEADER]${NC} $1"
}

# Check if Docker is running
if ! docker info &> /dev/null; then
    print_error "Docker is not running. Please start Docker first."
    exit 1
fi

# Check if Docker Compose is available
if ! docker compose version &> /dev/null; then
    print_error "Docker Compose is not available. Please ensure Docker Desktop is running."
    exit 1
fi

print_header "Building and starting all services..."

# Build and start services
if docker compose up -d --build; then
    print_status "All services started successfully! 🎉"
    
    echo ""
    print_header "Service URLs:"
    echo -e "  🌐 Web UI: ${GREEN}http://localhost:8084/web-ui/${NC}"
    echo -e "  🚪 API Gateway: ${GREEN}http://localhost:8080${NC}"
    echo -e "  🔍 Eureka Dashboard: ${GREEN}http://localhost:8761${NC}"
    echo -e "  🗄️  PostgreSQL: ${GREEN}localhost:5432${NC}"
    
    echo ""
    print_header "Service Status:"
    docker compose ps
    
    echo ""
    print_header "To view logs:"
    echo "  docker compose logs -f [service-name]"
    echo "  docker compose logs -f  # All services"
    
    echo ""
    print_header "To stop services:"
    echo "  docker compose down"
    
    echo ""
    print_header "To restart a service:"
    echo "  docker compose restart [service-name]"
    
else
    print_error "Failed to start services. Check the logs for details."
    exit 1
fi
