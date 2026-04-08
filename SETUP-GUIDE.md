# 🚀 Complete Setup Guide

## Backend + MySQL + Angular Integration

This guide will help you set up the complete backend with MySQL and connect it to your Angular registration form.

---

## 📋 Quick Overview

**Angular Form Fields:** name, email, phone, course, message  
**Backend API:** Node.js + Express + MySQL  
**Database:** lms_db  

---

## 📋 Setup Steps

### Step 1: Install MySQL and Create Database

1. Install MySQL if not already installed
2. Open MySQL Command Line or MySQL Workbench
3. Run the database setup script:

```bash
cd backend
mysql -u root -p < database-setup.sql
```

Or manually execute:
```sql
CREATE DATABASE lms_db;
USE lms_db;

CREATE TABLE registrations (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL,
  phone VARCHAR(20) NOT NULL,
  course VARCHAR(100) NOT NULL,
  message TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### Step 2: Configure Backend

1. Navigate to backend folder:
```bash
cd backend
```

2. Edit `.env` file and update your MySQL password:
```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_actual_password  # ⚠️ UPDATE THIS
DB_NAME=lms_db
PORT=3000
```

3. Install dependencies:
```bash
npm install
```

4. Start the server:
```bash
npm start
```

You should see:
```
✅ Connected to MySQL Database
🚀 Server running on port 3000
📍 API endpoint: http://localhost:3000/api/register
```

### Step 3: Test Backend API

Test using cURL or Postman:

```bash
curl -X POST http://localhost:3000/api/register ^
  -H "Content-Type: application/json" ^
  -d "{\"name\":\"Test User\",\"email\":\"test@example.com\",\"phone\":\"9876543210\",\"course\":\"Java\",\"message\":\"Hello\"}"
```

Expected Response:
```json
{
  "success": true,
  "message": "Registration successful",
  "id": 1
}
```

### Step 4: Run Angular Application

1. Open a new terminal
2. Navigate to Angular project:
```bash
cd training-website
```

3. Start Angular dev server:
```bash
npm start
# or
ng serve
```

4. Open browser: `http://localhost:4200`

### Step 5: Test Complete Flow

1. Navigate to Registration page
2. Fill in the form
3. Submit
4. Check if data is saved in MySQL:

```sql
USE lms_db;
SELECT * FROM registrations;
```

---

## 🔍 Troubleshooting

### Backend Issues

**Error: Connection refused**
- Check if MySQL is running
- Verify credentials in `.env`

**Error: Database doesn't exist**
- Run `database-setup.sql` script

**Error: Port 3000 in use**
- Change PORT in `.env` or kill the process:
```bash
netstat -ano | findstr :3000
taskkill /PID <process_id> /F
```

### Frontend Issues

**CORS Error**
- Backend already has CORS enabled
- Make sure backend is running on port 3000

**Form validation errors**
- Check field names match between form and service

**404 Not Found**
- Verify backend URL: `http://localhost:3000/api/register`

---

## 📁 Project Structure

```
03_task/
├── backend/
│   ├── server.js              # Express server with MySQL
│   ├── package.json           # Dependencies
│   ├── .env                   # Database config (UPDATE PASSWORD!)
│   ├── database-setup.sql     # Database creation script
│   └── README.md              # Backend documentation
│
└── training-website/
    └── src/app/
        ├── registration/      # Registration component
        └── services/
            └── course.service.ts  # HTTP service (Updated)
```

---

## ✅ Verification Checklist

- [ ] MySQL installed and running
- [ ] Database `lms_db` created
- [ ] Table `registrations` created
- [ ] `.env` file configured with correct password
- [ ] Backend dependencies installed (`npm install`)
- [ ] Backend server running on port 3000
- [ ] Backend API tested successfully
- [ ] Angular app running
- [ ] Form submission works
- [ ] Data saved in MySQL database

---

## 🎯 Next Steps

1. Add form field validation messages
2. Add loading indicators during submission
3. Add success/error toast notifications
4. Implement backend validation
5. Add authentication (JWT)
6. Deploy to production

---

## 📞 Need Help?

Check the README files in:
- `backend/README.md` - Backend documentation
- `training-website/README.md` - Frontend documentation
