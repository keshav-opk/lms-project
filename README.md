# Training Website - Full Stack Application

Complete Learning Management System (LMS) with Angular frontend and Node.js + MySQL backend.

## 🌟 Features

- ✅ Modern Angular 18+ Frontend
- ✅ Node.js + Express Backend API
- ✅ MySQL Database Integration
- ✅ Responsive Course Registration Form
- ✅ Form Validation (Frontend & Backend)
- ✅ RESTful API Design
- ✅ SQL Injection Protection
- ✅ CORS Enabled

## 📦 Project Structure

```
03_task/
├── backend/                          # Node.js + Express + MySQL
│   ├── server.js                    # Main server file with API routes
│   ├── package.json                 # Backend dependencies
│   ├── .env                         # Database configuration
│   ├── database-setup.sql           # SQL setup script
│   ├── start.bat                    # Quick start script (Windows)
│   └── README.md                    # Backend documentation
│
├── training-website/                # Angular Frontend
│   ├── src/
│   │   └── app/
│   │       ├── registration/        # Registration form component
│   │       └── services/
│   │           └── course.service.ts  # HTTP service for API calls
│   └── ...
│
├── QUICK-START.md                   # ⚡ Start here! (5-minute setup)
├── SETUP-GUIDE.md                   # Detailed setup instructions
└── README.md                        # This file
```

## 🚀 Quick Start (5 Minutes)

See **[QUICK-START.md](QUICK-START.md)** for step-by-step instructions.

**TL;DR:**
```powershell
# 1. Create MySQL database
mysql -u root -p < backend/database-setup.sql

# 2. Configure backend/.env with your MySQL password

# 3. Start backend (Terminal 1)
cd backend
npm install
npm start

# 4. Start frontend (Terminal 2)
cd training-website
npm start

# 5. Open http://localhost:4200
```

## 💻 Tech Stack

### Frontend
- **Framework:** Angular 18+
- **Styling:** Bootstrap 5
- **Forms:** Reactive Forms
- **HTTP:** HttpClient
- **Routing:** Angular Router

### Backend
- **Runtime:** Node.js
- **Framework:** Express.js
- **Database:** MySQL 8.0+
- **Dependencies:** mysql2, cors, dotenv

## 📊 Database Schema

**Table:** `registrations`

| Column       | Type         | Constraints    |
|--------------|--------------|----------------|
| id           | INT          | PRIMARY KEY, AUTO_INCREMENT |
| name         | VARCHAR(100) | NOT NULL       |
| email        | VARCHAR(100) | NOT NULL       |
| phone        | VARCHAR(20)  | NOT NULL       |
| course       | VARCHAR(100) | NOT NULL       |
| message      | TEXT         | NULL           |
| created_at   | TIMESTAMP    | DEFAULT NOW()  |

## 🔌 API Endpoints

### Health Check
```
GET http://localhost:3000/
```

### Register for Course
```http
POST http://localhost:3000/api/register
Content-Type: application/json

{
  "name": "John Doe",
  "email": "john@example.com",
  "phone": "9876543210",
  "course": "Java",
  "message": "Looking forward to learning"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Registration successful! We will contact you soon.",
  "id": 1,
  "data": {
    "name": "John Doe",
    "email": "john@example.com",
    "phone": "9876543210",
    "course": "Java",
    "message": "Looking forward to learning"
  }
}
```

### Get All Registrations
```
GET http://localhost:3000/api/registrations
```

### Get Single Registration
```
GET http://localhost:3000/api/registrations/:id
```

## ✅ Features Implemented

### Frontend (Angular)
- ✅ Reactive form with validation
- ✅ Real-time validation feedback
- ✅ Success/Error message display
- ✅ HTTP POST integration
- ✅ Form reset on success
- ✅ Bootstrap styling

### Backend (Node.js)
- ✅ Express server setup
- ✅ MySQL connection pooling
- ✅ Parameterized queries (SQL injection prevention)
- ✅ Input validation
- ✅ Error handling
- ✅ CORS enabled
- ✅ Environment variables
- ✅ RESTful API design

### Database (MySQL)
- ✅ Proper schema design
- ✅ Indexes for performance
- ✅ Timestamps for audit trail
- ✅ Data validation

## 🔒 Security Features

- ✅ Parameterized SQL queries (prevents SQL injection)
- ✅ Email validation (regex pattern)
- ✅ Phone validation (10-digit format)
- ✅ Input sanitization
- ✅ CORS configuration
- ✅ Environment-based secrets

## 📝 Configuration

### Backend Configuration (.env)
```env
PORT=3000
NODE_ENV=development
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_password    # ⚠️ Update this!
DB_NAME=lms_db
```

### Frontend Configuration
API endpoint is configured in `course.service.ts`:
```typescript
private apiUrl = 'http://localhost:3000/api';
```

## 🧪 Testing

### Test Backend API
```powershell
# Using curl (Windows PowerShell)
curl -X POST http://localhost:3000/api/register `
  -H "Content-Type: application/json" `
  -d '{"name":"Test User","email":"test@example.com","phone":"9876543210","course":"Java","message":"Test"}'
```

### Verify Database
```sql
USE lms_db;
SELECT * FROM registrations;
```

## 📚 Documentation

- **[QUICK-START.md](QUICK-START.md)** - Fast 5-minute setup guide
- **[SETUP-GUIDE.md](SETUP-GUIDE.md)** - Detailed setup with troubleshooting
- **[backend/README.md](backend/README.md)** - Backend API documentation
- **[.github/copilot-instructions.md](.github/copilot-instructions.md)** - Project specifications

## 🐛 Troubleshooting

### Common Issues

**Backend connection error:**
- Verify MySQL is running
- Check credentials in `.env`
- Ensure database `lms_db` exists

**CORS errors:**
- Backend already configured for CORS
- Ensure backend is running on port 3000

**Form submission fails:**
- Check browser console (F12) for errors
- Verify all required fields are filled
- Check backend terminal for error messages

### Debug Mode

Enable detailed error messages by setting in `.env`:
```env
NODE_ENV=development
```

## 🎯 Next Steps / Enhancements

- [ ] Add user authentication (JWT)
- [ ] Implement course management dashboard
- [ ] Add email notifications
- [ ] Add data export functionality
- [ ] Implement pagination for registration list
- [ ] Add file upload for documents
- [ ] Deploy to production (AWS/Azure/Heroku)

## 📞 Support

For issues or questions:
1. Check [SETUP-GUIDE.md](SETUP-GUIDE.md) troubleshooting section
2. Review backend logs in terminal
3. Check browser console for frontend errors

## 📄 License

This is an educational project for training purposes.

---

**Made with ❤️ for Learning Management**
