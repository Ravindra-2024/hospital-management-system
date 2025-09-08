#!/bin/bash

echo "🛑 Stopping Hospital Management System"
echo "===================================="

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

# Check if Docker Compose is available
if ! docker compose version &> /dev/null; then
    print_error "Docker Compose is not available. Please ensure Docker Desktop is running."
    exit 1
fi

print_header "Stopping all services..."

# Stop services
if docker compose down; then
    print_status "All services stopped successfully! ✅"
    
    echo ""
    print_header "To remove volumes (database data):"
    echo "  docker compose down -v"
    
    echo ""
    print_header "To remove images:"
    echo "  docker compose down --rmi all"
    
else
    print_error "Failed to stop services."
    exit 1
fi
