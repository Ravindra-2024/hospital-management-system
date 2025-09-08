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

print_header "Loading Sample Data into Hospital Database"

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

# Check if sample-data.sql exists
if [ ! -f "sample-data.sql" ]; then
    print_error "sample-data.sql file not found in current directory."
    exit 1
fi

print_info "Copying sample-data.sql to database container..."
docker cp sample-data.sql hospital-postgres:/tmp/sample-data.sql

if [ $? -eq 0 ]; then
    print_success "Sample data file copied successfully"
else
    print_error "Failed to copy sample data file"
    exit 1
fi

print_info "Loading sample data into database..."
docker exec hospital-postgres psql -U hospital_user -d hospital_db -f /tmp/sample-data.sql

if [ $? -eq 0 ]; then
    print_success "Sample data loaded successfully"
else
    print_error "Failed to load sample data"
    exit 1
fi

print_info "Verifying data..."

# Count records in each table
DOCTORS_COUNT=$(docker exec hospital-postgres psql -U hospital_user -d hospital_db -t -c "SELECT COUNT(*) FROM doctors;" | tr -d ' ')
PATIENTS_COUNT=$(docker exec hospital-postgres psql -U hospital_user -d hospital_db -t -c "SELECT COUNT(*) FROM patients;" | tr -d ' ')
APPOINTMENTS_COUNT=$(docker exec hospital-postgres psql -U hospital_user -d hospital_db -t -c "SELECT COUNT(*) FROM appointments;" | tr -d ' ')

echo ""
print_header "Database Summary"
echo -e "${GREEN}👨‍⚕️  Doctors: $DOCTORS_COUNT${NC}"
echo -e "${GREEN}🏥 Patients: $PATIENTS_COUNT${NC}"
echo -e "${GREEN}📅 Appointments: $APPOINTMENTS_COUNT${NC}"

echo ""
print_header "Sample Data Verification"
echo -e "${YELLOW}You can now test the services:${NC}"
echo -e "  🌐 Web UI: http://localhost:8084/web-ui/"
echo -e "  🚪 API Gateway: http://localhost:8080"
echo -e "  📊 Doctors API: http://localhost:8080/api/doctors"
echo -e "  👥 Patients API: http://localhost:8080/api/patients"
echo -e "  📅 Appointments API: http://localhost:8080/api/appointments"

echo ""
print_success "Sample data loading completed successfully! 🎉"
