#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_header() {
    echo -e "${BLUE}===================================================${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}===================================================${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

print_info() {
    echo -e "${YELLOW}ℹ️  $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_header "Resetting Hospital Database"

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    print_error "Docker is not running. Please start Docker first."
    exit 1
fi

# Check if the database container is running
if ! docker ps | grep -q "hospital-postgres"; then
    print_error "PostgreSQL container is not running. Please start the services first using ./start-services.sh"
    exit 1
fi

print_warning "This will DELETE ALL DATA from the database!"
read -p "Are you sure you want to continue? (y/N): " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    print_info "Operation cancelled."
    exit 0
fi

print_info "Clearing existing data..."

# Clear all tables
docker exec hospital-postgres psql -U hospital_user -d hospital_db -c "
    DELETE FROM appointments;
    DELETE FROM patients;
    DELETE FROM doctors;
    ALTER SEQUENCE doctors_id_seq RESTART WITH 1;
    ALTER SEQUENCE patients_id_seq RESTART WITH 1;
    ALTER SEQUENCE appointments_id_seq RESTART WITH 1;
"

if [ $? -eq 0 ]; then
    print_success "Database cleared successfully"
else
    print_error "Failed to clear database"
    exit 1
fi

print_info "Loading fresh sample data..."
./load-sample-data.sh

print_success "Database reset completed successfully! 🎉"
