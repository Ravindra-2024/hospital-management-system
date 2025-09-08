# 🌐 Browser Login Troubleshooting Guide

## ✅ **Working Admin Credentials:**

| Field | Value |
|-------|-------|
| **Username** | `RNM` |
| **Password** | `admin123` |
| **Email** | `ravi@gmail.com` |
| **Role** | `ROLE_ADMIN` |

## 🔍 **Troubleshooting Steps:**

### **Step 1: Clear Browser Cache**
- **Chrome/Edge**: Press `Ctrl+Shift+Delete` → Clear browsing data
- **Firefox**: Press `Ctrl+Shift+Delete` → Clear recent history
- **Safari**: Press `Cmd+Option+E` → Empty caches

### **Step 2: Open Browser Developer Tools**
- **Chrome/Edge**: Press `F12` or `Ctrl+Shift+I`
- **Firefox**: Press `F12` or `Ctrl+Shift+I`
- **Safari**: Press `Cmd+Option+I`

### **Step 3: Check Console for Errors**
1. Go to `http://localhost:8084/web-ui/login`
2. Open Developer Tools → Console tab
3. Try to login with the credentials above
4. Look for any JavaScript errors

### **Step 4: Check Network Tab**
1. In Developer Tools → Network tab
2. Try to login
3. Look for failed requests (red entries)
4. Check if the request to `http://localhost:8085/api/auth/signin` is being made

### **Step 5: Test API Directly**
Open the test file I created: `test-login.html` in your browser to test the API directly.

## 🚨 **Common Issues & Solutions:**

### **Issue 1: CORS Error**
**Error**: `Access to fetch at 'http://localhost:8085/api/auth/signin' from origin 'http://localhost:8084' has been blocked by CORS policy`

**Solution**: The Auth Service needs CORS configuration. Let me check and fix this.

### **Issue 2: Network Error**
**Error**: `Failed to fetch` or `Network error`

**Solution**: 
- Check if Auth Service is running: `docker ps | grep auth`
- Check Auth Service logs: `docker logs hospital-auth-service`

### **Issue 3: JavaScript Error**
**Error**: `authManager is not defined` or similar

**Solution**: 
- Check if `auth.js` is loading: `http://localhost:8084/js/auth.js`
- Check browser console for JavaScript errors

### **Issue 4: Wrong Credentials**
**Error**: `Invalid username or password`

**Solution**: Use the working credentials:
- Username: `testadmin`
- Password: `admin123`

## 🔧 **Quick Fixes:**

### **Fix 1: Restart Services**
```bash
# Restart Auth Service
docker restart hospital-auth-service

# Restart Web UI Service
docker restart hospital-web-ui-service

# Wait 30 seconds for services to start
sleep 30
```

### **Fix 2: Check Service Status**
```bash
# Check all services
docker ps

# Check Auth Service logs
docker logs hospital-auth-service --tail 20

# Check Web UI Service logs
docker logs hospital-web-ui-service --tail 20
```

### **Fix 3: Test API Directly**
```bash
# Test login API
curl -X POST http://localhost:8085/api/auth/signin \
  -H "Content-Type: application/json" \
  -d '{"username":"testadmin","password":"admin123"}'
```

## 📋 **Step-by-Step Browser Test:**

### **1. Open Browser**
- Go to: `http://localhost:8084/web-ui/login`

### **2. Open Developer Tools**
- Press `F12`
- Go to Console tab

### **3. Enter Credentials**
- Username: `testadmin`
- Password: `admin123`

### **4. Click Sign In**
- Watch the console for any errors
- Check Network tab for API calls

### **5. Expected Result**
- Should redirect to dashboard
- Should show admin user info
- Should have logout option

## 🎯 **Alternative Test Method:**

### **Use the Test HTML File**
1. Open `test-login.html` in your browser
2. It will test the API directly
3. Shows detailed error information
4. Helps identify the exact issue

## 📞 **If Still Not Working:**

### **Check These URLs:**
- **Web UI Login**: http://localhost:8084/web-ui/login
- **Auth API**: http://localhost:8085/api/auth/signin
- **Test Page**: file:///path/to/test-login.html

### **Check Service Status:**
```bash
# All services should be running
docker ps | grep hospital
```

### **Check Logs:**
```bash
# Auth Service logs
docker logs hospital-auth-service

# Web UI Service logs
docker logs hospital-web-ui-service
```

---

## 🎉 **Working Credentials Summary:**

- **URL**: http://localhost:8084/web-ui/login
- **Username**: `testadmin`
- **Password**: `admin123`
- **Role**: `ROLE_ADMIN`

**Try these credentials in your browser now!**

