#!/bin/bash

# Build All Services Script
echo "🚀 Building All Hospital Management Services..."
echo "================================================"

# Function to run build script
run_build_script() {
    local service_name=$1
    local script_path=$2
    
    echo ""
    echo "📋 Building $service_name..."
    echo "----------------------------------------"
    
    if [ -f "$script_path" ]; then
        chmod +x "$script_path"
        bash "$script_path"
        if [ $? -eq 0 ]; then
            echo "✅ $service_name build completed successfully!"
        else
            echo "❌ $service_name build failed!"
            exit 1
        fi
    else
        echo "❌ Build script not found: $script_path"
        exit 1
    fi
}

# Build all services in order
run_build_script "Discovery Service" "scripts/build-discovery-service.sh"
run_build_script "Doctor Service" "scripts/build-doctor-service.sh"
run_build_script "Patient Service" "scripts/build-patient-service.sh"
run_build_script "Appointment Service" "scripts/build-appointment-service.sh"
run_build_script "Auth Service" "scripts/build-auth-service.sh"
run_build_script "API Gateway" "scripts/build-api-gateway.sh"
run_build_script "Web UI Service" "scripts/build-web-ui-service.sh"

echo ""
echo "🎉 All services built successfully!"
echo "================================================"
echo "📁 JAR files are ready in their respective target directories"
echo "🐳 Ready for Docker containerization!"
