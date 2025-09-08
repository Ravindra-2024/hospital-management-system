# Project Structure Overview

```
HSPTL_MGMT/
├── backend/
│   ├── discovery-service/           # Eureka Server (Port: 8761)
│   │   ├── src/main/java/com/hospital/discovery/
│   │   │   └── DiscoveryServiceApplication.java
│   │   ├── src/main/resources/
│   │   │   └── application.yml
│   │   ├── Dockerfile
│   │   └── pom.xml
│   │
│   ├── api-gateway/                # API Gateway (Port: 8080)
│   │   ├── src/main/java/com/hospital/gateway/
│   │   │   └── ApiGatewayApplication.java
│   │   ├── src/main/resources/
│   │   │   └── application.yml
│   │   ├── Dockerfile
│   │   └── pom.xml
│   │
│   ├── doctor-service/             # Doctor Management (Port: 8081)
│   │   ├── src/main/java/com/hospital/doctor/
│   │   │   ├── DoctorServiceApplication.java
│   │   │   ├── controller/
│   │   │   │   └── DoctorController.java
│   │   │   ├── model/
│   │   │   │   └── Doctor.java
│   │   │   ├── repository/
│   │   │   │   └── DoctorRepository.java
│   │   │   └── service/
│   │   │       └── DoctorService.java
│   │   ├── src/main/resources/
│   │   │   └── application.yml
│   │   ├── Dockerfile
│   │   └── pom.xml
│   │
│   ├── patient-service/            # Patient Management (Port: 8082)
│   │   ├── src/main/java/com/hospital/patient/
│   │   │   ├── PatientServiceApplication.java
│   │   │   ├── controller/
│   │   │   │   └── PatientController.java
│   │   │   ├── model/
│   │   │   │   └── Patient.java
│   │   │   ├── repository/
│   │   │   │   └── PatientRepository.java
│   │   │   └── service/
│   │   │       └── PatientService.java
│   │   ├── src/main/resources/
│   │   │   └── application.yml
│   │   ├── Dockerfile
│   │   └── pom.xml
│   │
│   ├── appointment-service/         # Appointment Management (Port: 8083)
│   │   ├── src/main/java/com/hospital/appointment/
│   │   │   ├── AppointmentServiceApplication.java
│   │   │   ├── controller/
│   │   │   │   └── AppointmentController.java
│   │   │   ├── model/
│   │   │   │   └── Appointment.java
│   │   │   ├── repository/
│   │   │   │   └── AppointmentRepository.java
│   │   │   └── service/
│   │   │       └── AppointmentService.java
│   │   ├── src/main/resources/
│   │   │   └── application.yml
│   │   ├── Dockerfile
│   │   └── pom.xml
│   │
│   └── web-ui-service/             # Web Interface (Port: 8084)
│       ├── src/main/java/com/hospital/webui/
│       │   ├── WebUiServiceApplication.java
│       │   ├── controller/
│       │   │   └── WebController.java
│       │   └── config/
│       │       └── WebClientConfig.java
│       ├── src/main/resources/
│       │   ├── application.yml
│       │   └── templates/
│       │       ├── index.html
│       │       ├── doctors.html
│       │       ├── patients.html
│       │       ├── appointments.html
│       │       └── dashboard.html
│       ├── Dockerfile
│       └── pom.xml
│
├── docker-compose.yml              # Docker Compose configuration
├── build-all.sh                   # Build script for all services
├── start-services.sh              # Start all services script
├── stop-services.sh               # Stop all services script
├── sample-data.sql                # Sample data for database
├── README.md                      # Comprehensive documentation
└── PROJECT_STRUCTURE.md           # This file
```

## Service Dependencies

```
PostgreSQL Database
       ↓
Discovery Service (Eureka Server)
       ↓
┌─────────────────────────────────────┐
│           API Gateway               │
└─────────────────────────────────────┘
       ↓
┌─────────────┬─────────────┬─────────────┬─────────────┐
│Doctor Service│Patient Service│Appointment │Web UI Service│
│             │              │   Service   │             │
└─────────────┴─────────────┴─────────────┴─────────────┘
```

## Database Schema

### Doctors Table
- `id` (Primary Key)
- `name` (VARCHAR)
- `specialization` (VARCHAR)
- `phone_number` (VARCHAR, Unique)
- `email` (VARCHAR, Unique)
- `experience_years` (INTEGER)
- `consultation_fee` (DECIMAL)

### Patients Table
- `id` (Primary Key)
- `name` (VARCHAR)
- `phone_number` (VARCHAR, Unique)
- `email` (VARCHAR, Unique)
- `date_of_birth` (DATE)
- `gender` (VARCHAR)
- `address` (TEXT)
- `emergency_contact` (VARCHAR)
- `medical_history` (TEXT)
- `allergies` (TEXT)

### Appointments Table
- `id` (Primary Key)
- `doctor_id` (Foreign Key)
- `patient_id` (Foreign Key)
- `appointment_date_time` (TIMESTAMP)
- `status` (VARCHAR)
- `notes` (TEXT)
- `prescription` (TEXT)
- `diagnosis` (TEXT)
- `created_at` (TIMESTAMP)
- `updated_at` (TIMESTAMP)

## Technology Stack

- **Backend**: Spring Boot 3.2.0, Spring Cloud 2023.0.0
- **Database**: PostgreSQL 15
- **Service Discovery**: Netflix Eureka
- **API Gateway**: Spring Cloud Gateway
- **Frontend**: Thymeleaf, Bootstrap 5, Chart.js
- **Containerization**: Docker, Docker Compose
- **Java Version**: JDK 21
- **Build Tool**: Maven 3.6+

## Port Allocation

| Service | Port | Purpose |
|---------|------|---------|
| Discovery Service | 8761 | Eureka Server Dashboard |
| API Gateway | 8080 | Main Entry Point |
| Doctor Service | 8081 | Doctor Management APIs |
| Patient Service | 8082 | Patient Management APIs |
| Appointment Service | 8083 | Appointment Management APIs |
| Web UI Service | 8084 | Web Interface |
| PostgreSQL | 5432 | Database |

## Key Features

### Microservices Architecture
- Service discovery and registration
- API gateway for routing
- Independent service deployment
- Scalable and maintainable

### Web Interface
- Responsive design with Bootstrap
- Real-time data visualization
- CRUD operations for all entities
- Dashboard with statistics

### Database Features
- Relational data modeling
- Data validation and constraints
- Indexes for performance optimization
- Sample data for testing

### DevOps Features
- Docker containerization
- Docker Compose orchestration
- Automated build scripts
- Health checks and monitoring
