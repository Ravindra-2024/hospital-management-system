#!/bin/bash

# Run All Services Script
echo "🚀 Starting All Hospital Management Services..."
echo "================================================"

# Function to run service script
run_service_script() {
    local service_name=$1
    local script_path=$2
    
    echo ""
    echo "📋 Starting $service_name..."
    echo "----------------------------------------"
    
    if [ -f "$script_path" ]; then
        chmod +x "$script_path"
        bash "$script_path"
        if [ $? -eq 0 ]; then
            echo "✅ $service_name started successfully!"
        else
            echo "❌ $service_name failed to start!"
            exit 1
        fi
    else
        echo "❌ Service script not found: $script_path"
        exit 1
fi
}

# Create Docker network if it doesn't exist
echo "🌐 Creating Docker network..."
docker network create hsptl_mgmt_hospital-network 2>/dev/null || echo "Network already exists"

# Start services in correct order
run_service_script "PostgreSQL Database" "scripts/run-postgres.sh"
run_service_script "Discovery Service" "scripts/run-discovery-service.sh"
run_service_script "Doctor Service" "scripts/run-doctor-service.sh"
run_service_script "Patient Service" "scripts/run-patient-service.sh"
run_service_script "Appointment Service" "scripts/run-appointment-service.sh"
run_service_script "Auth Service" "scripts/run-auth-service.sh"
run_service_script "API Gateway" "scripts/run-api-gateway.sh"
run_service_script "Web UI Service" "scripts/run-web-ui-service.sh"
run_service_script "pgAdmin" "scripts/run-pgadmin.sh"

echo ""
echo "🎉 All services started successfully!"
echo "================================================"
echo ""
echo "🌐 Service URLs:"
echo "   📊 Eureka Dashboard: http://localhost:8761"
echo "   🖥️ Web Application: http://localhost:8084"
echo "   🔐 Login Page: http://localhost:8084/web-ui/login"
echo "   🗄️ pgAdmin: http://localhost:5050"
echo ""
echo "🔗 API Endpoints:"
echo "   🌐 API Gateway: http://localhost:8080"
echo "   👨‍⚕️ Doctor Service: http://localhost:8081"
echo "   🏥 Patient Service: http://localhost:8082"
echo "   📅 Appointment Service: http://localhost:8083"
echo "   🔐 Auth Service: http://localhost:8085"
echo ""
echo "📋 Check service status: docker ps"
echo "📋 View logs: docker logs <container-name>"
echo "🛑 Stop all services: docker compose down"
