# 🏥 Hospital Management System - Step by Step Guide

## 📋 Prerequisites

### System Requirements
- **Java**: JDK 21 or higher
- **Maven**: 3.6+ 
- **Docker**: 20.10+ with Docker Compose
- **Git**: For cloning the repository
- **Operating System**: Linux, macOS, or Windows with WSL2

### Verify Prerequisites
```bash
# Check Java version
java -version

# Check Maven version
mvn -version

# Check Docker version
docker --version
docker compose version

# Check if Docker is running
docker info
```

## 🚀 Quick Start (All Services at Once)

### Option 1: Using Docker Compose (Recommended)
```bash
# Clone the repository
git clone <repository-url>
cd HSPTL_MGMT

# Start all services
docker compose up -d

# Wait for all services to start (about 2-3 minutes)
sleep 180

# Check service status
docker ps
```

### Option 2: Using Individual Scripts
```bash
# Make scripts executable
chmod +x scripts/*.sh

# Build all services
./scripts/build-all-services.sh

# Start all services
./scripts/run-all-services.sh
```

## 🔧 Step-by-Step Manual Setup

### Step 1: Build All Services
```bash
# Navigate to project directory
cd HSPTL_MGMT

# Build all services
./scripts/build-all-services.sh
```

**Individual Build Commands:**
```bash
./scripts/build-discovery-service.sh
./scripts/build-doctor-service.sh
./scripts/build-patient-service.sh
./scripts/build-appointment-service.sh
./scripts/build-auth-service.sh
./scripts/build-api-gateway.sh
./scripts/build-web-ui-service.sh
```

### Step 2: Start Services One by One

#### 2.1 Start PostgreSQL Database
```bash
./scripts/run-postgres.sh
```
**Expected Output:**
- ✅ PostgreSQL is running successfully!
- 🌐 Port: 5432
- 🔗 Connection: localhost:5432

#### 2.2 Start Discovery Service (Eureka Server)
```bash
./scripts/run-discovery-service.sh
```
**Expected Output:**
- ✅ Discovery Service is running successfully!
- 🌐 Eureka Dashboard: http://localhost:8761

#### 2.3 Start Doctor Service
```bash
./scripts/run-doctor-service.sh
```
**Expected Output:**
- ✅ Doctor Service is running successfully!
- 🌐 API Endpoint: http://localhost:8081

#### 2.4 Start Patient Service
```bash
./scripts/run-patient-service.sh
```
**Expected Output:**
- ✅ Patient Service is running successfully!
- 🌐 API Endpoint: http://localhost:8082

#### 2.5 Start Appointment Service
```bash
./scripts/run-appointment-service.sh
```
**Expected Output:**
- ✅ Appointment Service is running successfully!
- 🌐 API Endpoint: http://localhost:8083

#### 2.6 Start Auth Service
```bash
./scripts/run-auth-service.sh
```
**Expected Output:**
- ✅ Auth Service is running successfully!
- 🌐 API Endpoint: http://localhost:8085

#### 2.7 Start API Gateway
```bash
./scripts/run-api-gateway.sh
```
**Expected Output:**
- ✅ API Gateway is running successfully!
- 🌐 Gateway Endpoint: http://localhost:8080

#### 2.8 Start Web UI Service
```bash
./scripts/run-web-ui-service.sh
```
**Expected Output:**
- ✅ Web UI Service is running successfully!
- 🌐 Web Application: http://localhost:8084

#### 2.9 Start pgAdmin (Optional)
```bash
./scripts/run-pgadmin.sh
```
**Expected Output:**
- ✅ pgAdmin is running successfully!
- 🌐 pgAdmin Web Interface: http://localhost:5050

## 🧪 Testing the Application

### 1. Check Service Status
```bash
# View all running containers
docker ps

# Check service logs
docker logs hospital-discovery-service
docker logs hospital-doctor-service
docker logs hospital-patient-service
docker logs hospital-appointment-service
docker logs hospital-auth-service
docker logs hospital-api-gateway
docker logs hospital-web-ui-service
```

### 2. Test API Endpoints
```bash
# Test Discovery Service
curl http://localhost:8761

# Test Doctor Service
curl http://localhost:8081/api/doctors

# Test Patient Service
curl http://localhost:8082/api/patients

# Test Appointment Service
curl http://localhost:8083/api/appointments

# Test Auth Service
curl -X POST http://localhost:8085/api/auth/signup \
  -H "Content-Type: application/json" \
  -d '{"username":"testuser","email":"test@hospital.com","password":"test123","role":"USER"}'
```

### 3. Access Web Application
- **Main Application**: http://localhost:8084
- **Login Page**: http://localhost:8084/web-ui/login
- **Signup Page**: http://localhost:8084/web-ui/signup
- **Dashboard**: http://localhost:8084/web-ui/dashboard
- **Doctors**: http://localhost:8084/web-ui/doctors
- **Patients**: http://localhost:8084/web-ui/patients
- **Appointments**: http://localhost:8084/web-ui/appointments

### 4. Access Admin Tools
- **Eureka Dashboard**: http://localhost:8761
- **pgAdmin**: http://localhost:5050
  - Email: admin@hospital.com
  - Password: admin123

## 🔍 Troubleshooting

### Common Issues

#### 1. Docker Not Running
```bash
# Start Docker service
sudo systemctl start docker

# Check Docker status
sudo systemctl status docker
```

#### 2. Port Already in Use
```bash
# Find process using port
sudo netstat -tulpn | grep :8080

# Kill process
sudo kill -9 <PID>
```

#### 3. Service Not Starting
```bash
# Check service logs
docker logs <container-name>

# Restart specific service
docker restart <container-name>
```

#### 4. Database Connection Issues
```bash
# Check PostgreSQL logs
docker logs hospital-postgres

# Restart PostgreSQL
docker restart hospital-postgres
```

### Service Dependencies
```
PostgreSQL → Discovery Service → All Other Services
```

**Start Order:**
1. PostgreSQL Database
2. Discovery Service (Eureka)
3. Doctor Service
4. Patient Service
5. Appointment Service
6. Auth Service
7. API Gateway
8. Web UI Service
9. pgAdmin (Optional)

## 🛑 Stopping Services

### Stop All Services
```bash
# Using Docker Compose
docker compose down

# Using individual containers
docker stop hospital-web-ui-service hospital-api-gateway hospital-auth-service hospital-appointment-service hospital-patient-service hospital-doctor-service hospital-discovery-service hospital-postgres hospital-pgadmin
```

### Stop Individual Services
```bash
# Stop specific service
docker stop <container-name>

# Remove specific container
docker rm <container-name>
```

## 📊 Service Ports

| Service | Port | URL |
|---------|------|-----|
| PostgreSQL | 5432 | localhost:5432 |
| Discovery Service | 8761 | http://localhost:8761 |
| Doctor Service | 8081 | http://localhost:8081 |
| Patient Service | 8082 | http://localhost:8082 |
| Appointment Service | 8083 | http://localhost:8083 |
| Web UI Service | 8084 | http://localhost:8084 |
| Auth Service | 8085 | http://localhost:8085 |
| API Gateway | 8080 | http://localhost:8080 |
| pgAdmin | 5050 | http://localhost:5050 |

## 🔐 Default Credentials

### Database
- **Database**: hospital_db
- **Username**: hospital_user
- **Password**: hospital_password

### pgAdmin
- **Email**: admin@hospital.com
- **Password**: admin123

### Sample Users (After Registration)
- **Username**: testuser
- **Password**: test123
- **Role**: USER

## 📝 Development Commands

### Rebuild Specific Service
```bash
# Rebuild and restart specific service
cd backend/<service-name>
mvn clean package -DskipTests
docker build -t hsptl_mgmt-<service-name> .
docker stop hospital-<service-name>
docker rm hospital-<service-name>
docker run -d --name hospital-<service-name> --network hsptl_mgmt_hospital-network -e SPRING_PROFILES_ACTIVE=docker -p <port>:<port> hsptl_mgmt-<service-name>
```

### View Logs
```bash
# Follow logs in real-time
docker logs -f hospital-<service-name>

# View last 100 lines
docker logs --tail 100 hospital-<service-name>
```

### Database Operations
```bash
# Connect to PostgreSQL
docker exec -it hospital-postgres psql -U hospital_user -d hospital_db

# Run SQL commands
docker exec hospital-postgres psql -U hospital_user -d hospital_db -c "SELECT * FROM users;"
```

## 🎯 Next Steps

1. **Access the Web Application**: http://localhost:8084
2. **Register a new user**: Use the signup page
3. **Login**: Use your credentials
4. **Explore the Dashboard**: View statistics and charts
5. **Manage Data**: Add/edit doctors, patients, and appointments
6. **Monitor Services**: Check Eureka dashboard for service health

## 📞 Support

If you encounter any issues:
1. Check the troubleshooting section above
2. Review service logs using `docker logs <container-name>`
3. Ensure all prerequisites are met
4. Verify Docker is running properly
5. Check if all required ports are available

---

**🎉 Congratulations! Your Hospital Management System is now running successfully!**
