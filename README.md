Solution:
Open your browser and go to: http://localhost:5050
Enter exactly: admin@hospital.com (with the @ symbol)
Enter password: admin123
Click Login
🗄️ After Login - Add Database Connection:
Once logged in, you'll need to add the PostgreSQL server:
Right-click "Servers" → Register → Server
General Tab: Name: Hospital Database
Connection Tab:
Host: hospital-postgres
Port: 5432
Database: hospital_db
Username: hospital_user
Password: hospital_password





# Hospital Management System - Microservices Architecture

A comprehensive microservice-based Spring Boot application for hospital management with PostgreSQL database, built using JDK 21 and Docker Compose.

## 🏗️ Architecture Overview

This application follows a microservices architecture with the following components:

- **Discovery Service (Eureka Server)** - Service registry and discovery
- **API Gateway** - Single entry point for all client requests
- **Doctor Service** - Manages doctor information and profiles
- **Patient Service** - Handles patient records and medical history
- **Appointment Service** - Manages appointment scheduling and tracking
- **Web UI Service** - Provides web interface using Thymeleaf templates
- **PostgreSQL Database** - Centralized database for all services

## 📋 Prerequisites

Before running this application, ensure you have the following installed:

- **JDK 21** - Java Development Kit version 21
- **Maven 3.6+** - Build automation tool
- **Docker** - Containerization platform
- **Docker Compose** - Multi-container Docker application tool
- **Git** - Version control system

### Installation Commands

#### Ubuntu/Debian:
```bash
# Install JDK 21
sudo apt update
sudo apt install openjdk-21-jdk

# Install Maven
sudo apt install maven

# Install Docker
sudo apt install docker.io docker-compose

# Start Docker service
sudo systemctl start docker
sudo systemctl enable docker

# Add user to docker group (optional)
sudo usermod -aG docker $USER
```

#### CentOS/RHEL:
```bash
# Install JDK 21
sudo yum install java-21-openjdk-devel

# Install Maven
sudo yum install maven

# Install Docker
sudo yum install docker docker-compose

# Start Docker service
sudo systemctl start docker
sudo systemctl enable docker
```

## 🚀 Quick Start Guide

### Option 1: Using Docker Compose (Recommended)
```bash
# Clone the repository
git clone <repository-url>
cd HSPTL_MGMT

# Start all services
docker compose up -d

# Wait for services to start (about 2-3 minutes)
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

### Option 3: Step-by-Step Manual Setup

For detailed step-by-step instructions, see [STEP_BY_STEP_GUIDE.md](STEP_BY_STEP_GUIDE.md)

**Quick Commands:**
```bash
# Build individual services
./scripts/build-discovery-service.sh
./scripts/build-doctor-service.sh
./scripts/build-patient-service.sh
./scripts/build-appointment-service.sh
./scripts/build-auth-service.sh
./scripts/build-api-gateway.sh
./scripts/build-web-ui-service.sh

# Start services one by one
./scripts/run-postgres.sh
./scripts/run-discovery-service.sh
./scripts/run-doctor-service.sh
./scripts/run-patient-service.sh
./scripts/run-appointment-service.sh
./scripts/run-auth-service.sh
./scripts/run-api-gateway.sh
./scripts/run-web-ui-service.sh
./scripts/run-pgadmin.sh
```

### Database Management
```bash
# Load sample data into database
./load-sample-data.sh

# Reset database (clear all data and reload)
./reset-database.sh

# Check database status
docker exec hospital-postgres psql -U hospital_user -d hospital_db -c "SELECT 'Doctors' as table_name, COUNT(*) as count FROM doctors UNION ALL SELECT 'Patients', COUNT(*) FROM patients UNION ALL SELECT 'Appointments', COUNT(*) FROM appointments ORDER BY table_name;"
mvn clean package -DskipTests
```

### Step 3: Start All Services with Docker Compose
```bash
# Start all services
docker-compose up -d

# View logs
docker-compose logs -f

# Check service status
docker-compose ps
```

### Step 4: Access the Application

- **Web UI**: http://localhost:8084/web-ui/
- **API Gateway**: http://localhost:8080
- **Eureka Dashboard**: http://localhost:8761
- **PostgreSQL**: localhost:5432

## 🔧 Detailed Configuration

### Service Ports

| Service | Port | Description |
|---------|------|-------------|
| Discovery Service | 8761 | Eureka Server |
| API Gateway | 8080 | Main entry point |
| Doctor Service | 8081 | Doctor management |
| Patient Service | 8082 | Patient management |
| Appointment Service | 8083 | Appointment scheduling |
| Web UI Service | 8084 | Web interface |
| PostgreSQL | 5432 | Database |

### Database Configuration

The application uses PostgreSQL with the following default configuration:

- **Database Name**: hospital_db
- **Username**: hospital_user
- **Password**: hospital_password
- **Host**: postgres (Docker network) / localhost (local development)
- **Port**: 5432

### Environment Variables

You can customize the application using environment variables:

```bash
# Database Configuration
POSTGRES_DB=hospital_db
POSTGRES_USER=hospital_user
POSTGRES_PASSWORD=hospital_password

# Service Discovery
EUREKA_SERVER_URL=http://discovery-service:8761/eureka/
```

## 📊 API Endpoints

### Doctor Service (via API Gateway)
```
GET    /api/doctors                    - Get all doctors
GET    /api/doctors/{id}              - Get doctor by ID
POST   /api/doctors                    - Create new doctor
PUT    /api/doctors/{id}               - Update doctor
DELETE /api/doctors/{id}               - Delete doctor
GET    /api/doctors/specialization/{specialization} - Get doctors by specialization
GET    /api/doctors/search?name={name} - Search doctors by name
```

### Patient Service (via API Gateway)
```
GET    /api/patients                   - Get all patients
GET    /api/patients/{id}             - Get patient by ID
POST   /api/patients                  - Create new patient
PUT    /api/patients/{id}             - Update patient
DELETE /api/patients/{id}             - Delete patient
GET    /api/patients/search?name={name} - Search patients by name
GET    /api/patients/gender/{gender}  - Get patients by gender
```

### Appointment Service (via API Gateway)
```
GET    /api/appointments              - Get all appointments
GET    /api/appointments/{id}         - Get appointment by ID
POST   /api/appointments              - Create new appointment
PUT    /api/appointments/{id}         - Update appointment
DELETE /api/appointments/{id}         - Delete appointment
GET    /api/appointments/doctor/{doctorId} - Get appointments by doctor
GET    /api/appointments/patient/{patientId} - Get appointments by patient
GET    /api/appointments/status/{status} - Get appointments by status
PATCH  /api/appointments/{id}/status  - Update appointment status
```

## 🛠️ Development Guide

### Running Services Individually

#### 1. Start PostgreSQL
```bash
docker run --name hospital-postgres \
  -e POSTGRES_DB=hospital_db \
  -e POSTGRES_USER=hospital_user \
  -e POSTGRES_PASSWORD=hospital_password \
  -p 5432:5432 \
  -d postgres:15-alpine
```

#### 2. Start Discovery Service
```bash
cd backend/discovery-service
mvn spring-boot:run
```

#### 3. Start Other Services
```bash
# API Gateway
cd backend/api-gateway
mvn spring-boot:run

# Doctor Service
cd backend/doctor-service
mvn spring-boot:run

# Patient Service
cd backend/patient-service
mvn spring-boot:run

# Appointment Service
cd backend/appointment-service
mvn spring-boot:run

# Web UI Service
cd backend/web-ui-service
mvn spring-boot:run
```

### Testing the Application

#### 1. Test Service Discovery
```bash
# Check Eureka dashboard
curl http://localhost:8761

# Check registered services
curl http://localhost:8761/eureka/apps
```

#### 2. Test API Endpoints
```bash
# Create a doctor
curl -X POST http://localhost:8080/api/doctors \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Dr. John Smith",
    "specialization": "Cardiology",
    "phoneNumber": "1234567890",
    "email": "john.smith@hospital.com",
    "experienceYears": 10,
    "consultationFee": 150.00
  }'

# Create a patient
curl -X POST http://localhost:8080/api/patients \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Jane Doe",
    "phoneNumber": "0987654321",
    "email": "jane.doe@email.com",
    "dateOfBirth": "1990-01-01",
    "gender": "Female",
    "address": "123 Main St, City, State"
  }'

# Create an appointment
curl -X POST http://localhost:8080/api/appointments \
  -H "Content-Type: application/json" \
  -d '{
    "doctorId": 1,
    "patientId": 1,
    "appointmentDateTime": "2024-01-15T10:00:00",
    "status": "SCHEDULED",
    "notes": "Regular checkup"
  }'
```

## 🐳 Docker Commands

### Basic Docker Commands
```bash
# Build all services
docker-compose build

# Start all services
docker-compose up -d

# Stop all services
docker-compose down

# View logs
docker-compose logs -f [service-name]

# Scale a service
docker-compose up -d --scale doctor-service=2

# Remove all containers and volumes
docker-compose down -v
```

### Individual Service Management
```bash
# Start specific service
docker-compose up -d discovery-service

# Restart specific service
docker-compose restart doctor-service

# View service logs
docker-compose logs -f doctor-service

# Execute command in running container
docker-compose exec doctor-service bash
```

## 🔍 Monitoring and Debugging

### Health Checks
```bash
# Check service health
curl http://localhost:8080/actuator/health

# Check individual service health
curl http://localhost:8081/actuator/health  # Doctor Service
curl http://localhost:8082/actuator/health  # Patient Service
curl http://localhost:8083/actuator/health  # Appointment Service
```

### Database Access
```bash
# Connect to PostgreSQL
docker-compose exec postgres psql -U hospital_user -d hospital_db

# View database tables
\dt

# Query data
SELECT * FROM doctors;
SELECT * FROM patients;
SELECT * FROM appointments;
```

### Log Analysis
```bash
# View all logs
docker-compose logs

# View specific service logs
docker-compose logs doctor-service

# Follow logs in real-time
docker-compose logs -f

# View logs with timestamps
docker-compose logs -t
```

## 🚨 Troubleshooting

### Common Issues and Solutions

#### 1. Service Discovery Issues
```bash
# Check if Eureka is running
curl http://localhost:8761

# Check registered services
curl http://localhost:8761/eureka/apps

# Restart discovery service
docker-compose restart discovery-service
```

#### 2. Database Connection Issues
```bash
# Check PostgreSQL status
docker-compose ps postgres

# Check database logs
docker-compose logs postgres

# Restart database
docker-compose restart postgres
```

#### 3. Port Conflicts
```bash
# Check port usage
netstat -tulpn | grep :8080

# Kill process using port
sudo kill -9 $(lsof -t -i:8080)

# Change port in docker-compose.yml
```

#### 4. Memory Issues
```bash
# Check Docker memory usage
docker stats

# Increase Docker memory limit
# Edit Docker Desktop settings or /etc/docker/daemon.json
```

### Performance Optimization

#### 1. Database Optimization
```sql
-- Create indexes for better performance
CREATE INDEX idx_doctors_specialization ON doctors(specialization);
CREATE INDEX idx_patients_phone ON patients(phone_number);
CREATE INDEX idx_appointments_doctor_date ON appointments(doctor_id, appointment_date_time);
```

#### 2. JVM Tuning
```bash
# Add JVM options to Dockerfile
ENV JAVA_OPTS="-Xms512m -Xmx1024m -XX:+UseG1GC"
```

## 📈 Scaling and Production Deployment

### Horizontal Scaling
```bash
# Scale doctor service to 3 instances
docker-compose up -d --scale doctor-service=3

# Scale patient service to 2 instances
docker-compose up -d --scale patient-service=2
```

### Load Balancing
The API Gateway automatically handles load balancing across multiple instances of the same service.

### Production Considerations

1. **Environment Variables**: Use proper environment variables for sensitive data
2. **SSL/TLS**: Configure HTTPS for production
3. **Monitoring**: Implement proper monitoring and alerting
4. **Backup**: Set up database backup strategies
5. **Security**: Implement authentication and authorization
6. **Logging**: Configure centralized logging

## 📚 Additional Resources

- [Spring Boot Documentation](https://spring.io/projects/spring-boot)
- [Spring Cloud Documentation](https://spring.io/projects/spring-cloud)
- [Docker Documentation](https://docs.docker.com/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [Eureka Documentation](https://github.com/Netflix/eureka)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Support

For support and questions:
- Create an issue in the repository
- Contact the development team
- Check the troubleshooting section above

---

**Happy Coding! 🚀**
