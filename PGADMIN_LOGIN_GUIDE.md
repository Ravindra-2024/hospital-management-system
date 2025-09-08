# 🔐 pgAdmin Login Guide

## ✅ **pgAdmin is Running Successfully!**

**URL**: http://localhost:5050

## 🔑 **Correct Login Credentials:**

| Field | Value |
|-------|-------|
| **Email** | `admin@hospital.com` |
| **Password** | `admin123` |

## 📋 **Step-by-Step Login Instructions:**

### 1. **Open pgAdmin**
- Open your web browser
- Navigate to: `http://localhost:5050`

### 2. **Login Page**
You should see the pgAdmin login page with:
- Email field
- Password field
- Login button

### 3. **Enter Credentials**
- **Email**: `admin@hospital.com` ⚠️ **Make sure to include the @ symbol!**
- **Password**: `admin123`

### 4. **Click Login**
- Click the "Login" button
- You should be redirected to the pgAdmin dashboard

## 🗄️ **Adding PostgreSQL Server Connection:**

After logging in, you'll need to add the PostgreSQL server:

### 1. **Right-click "Servers"**
- In the left panel, right-click on "Servers"
- Select "Register" → "Server..."

### 2. **General Tab**
- **Name**: `Hospital Database` (or any name you prefer)

### 3. **Connection Tab**
- **Host name/address**: `hospital-postgres`
- **Port**: `5432`
- **Maintenance database**: `hospital_db`
- **Username**: `hospital_user`
- **Password**: `hospital_password`

### 4. **Save**
- Click "Save"
- The database connection should be established

## 🔍 **Troubleshooting:**

### **Issue**: "An email address must have an @-sign"
**Solution**: Make sure you're entering `admin@hospital.com` (with the @ symbol)

### **Issue**: Cannot access pgAdmin
**Solution**: 
```bash
# Check if pgAdmin is running
docker ps | grep pgadmin

# If not running, restart it
docker restart hospital-pgadmin
```

### **Issue**: Cannot connect to PostgreSQL
**Solution**: 
```bash
# Check if PostgreSQL is running
docker ps | grep postgres

# Check PostgreSQL logs
docker logs hospital-postgres
```

## 📊 **Database Information:**

| Service | Host | Port | Database | Username | Password |
|---------|------|------|----------|----------|----------|
| **PostgreSQL** | `hospital-postgres` | `5432` | `hospital_db` | `hospital_user` | `hospital_password` |
| **pgAdmin** | `localhost` | `5050` | - | `admin@hospital.com` | `admin123` |

## 🎯 **What You Can Do in pgAdmin:**

1. **View Tables**: Browse all database tables
2. **Run Queries**: Execute SQL queries
3. **View Data**: See patient, doctor, and appointment data
4. **Manage Database**: Create, modify, delete database objects
5. **Monitor**: Check database performance and logs

## 🚀 **Quick Test:**

After logging in and connecting to the database, try this query to see all tables:

```sql
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public';
```

This should show tables like:
- `users`
- `refresh_tokens`
- `doctors`
- `patients`
- `appointments`

---

## ✅ **Summary:**

- **pgAdmin URL**: http://localhost:5050
- **Login Email**: `admin@hospital.com`
- **Login Password**: `admin123`
- **Database Host**: `hospital-postgres`
- **Database Port**: `5432`
- **Database Name**: `hospital_db`
- **Database User**: `hospital_user`
- **Database Password**: `hospital_password`

**🎉 You should now be able to access pgAdmin and manage your PostgreSQL database!**

