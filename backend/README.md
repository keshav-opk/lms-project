# Backend API - Training Website

Node.js + Express + MySQL backend for the Training Website registration system.

## Prerequisites

- Node.js (v14 or higher)
- MySQL Server (v5.7 or higher)
- npm or yarn

## Setup Instructions

### 1. Install MySQL

Make sure MySQL is installed and running on your system.

### 2. Create Database

Run the SQL script to create the database and table:

```bash
mysql -u root -p < database-setup.sql
```

Or manually run the commands in MySQL Workbench/Command Line:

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

### 3. Configure Environment Variables

1. Open `.env` file
2. Update `DB_PASSWORD` with your MySQL root password
3. Update other settings if needed

```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_actual_password
DB_NAME=lms_db
PORT=3000
```

### 4. Install Dependencies

```bash
npm install
```

### 5. Start the Server

**Production mode:**
```bash
npm start
```

**Development mode (with auto-restart):**
```bash
npm run dev
```

## API Endpoints

### Health Check
```
GET /
```

### Register for Course
```
POST /api/register
Content-Type: application/json

{
  "name": "John Doe",
  "email": "john.doe@example.com",
  "phone": "9876543210",
  "course": "Java",
  "message": "Looking forward to learning Java"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Registration successful",
  "id": 1,
  "data": {
    "name": "John Doe",
    "email": "john.doe@example.com",
    "phone": "9876543210",
    "course": "Java",
    "message": "Looking forward to learning Java"
  }
}
```

### Get All Registrations
```
GET /api/registrations
```

### Get Single Registration
```
GET /api/registrations/:id
```

## Features

✅ Connection pooling for better performance  
✅ Parameterized queries (SQL injection prevention)  
✅ CORS enabled for frontend connection  
✅ Input validation  
✅ Proper error handling  
✅ Environment-based configuration  
✅ RESTful API design  

## Testing

Test the API using:
- Postman
- cURL
- Thunder Client (VS Code Extension)

**Example cURL:**
```bash
curl -X POST http://localhost:3000/api/register ^
  -H "Content-Type: application/json" ^
  -d "{\"name\":\"John Doe\",\"email\":\"john@example.com\",\"phone\":\"9876543210\",\"course\":\"Java\",\"message\":\"Hello\"}"
```

## Security Notes

- Never commit `.env` file to version control
- Use strong passwords for database
- In production, use proper authentication/authorization
- Enable rate limiting for APIs
- Use HTTPS in production

## Troubleshooting

**Connection Error:**
- Check if MySQL is running
- Verify credentials in `.env`
- Check if database `lms_db` exists

**Port Already in Use:**
- Change PORT in `.env` file
- Kill the process using port 3000

## Tech Stack

- **Runtime:** Node.js
- **Framework:** Express.js
- **Database:** MySQL
- **Packages:** mysql2, cors, dotenv
