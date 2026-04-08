# ⚡ QUICK START GUIDE

Follow these steps to get everything running in 5 minutes!

## Step 1: Set Up MySQL Database (2 minutes)

### Option A: Using MySQL Command Line
```powershell
# Login to MySQL
mysql -u root -p

# Run these commands:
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

# Type 'exit' to quit MySQL
```

### Option B: Using SQL File
```powershell
cd backend
mysql -u root -p < database-setup.sql
```

---

## Step 2: Configure Backend (1 minute)

1. Open `backend\.env` in any text editor
2. Replace `your_password` with your actual MySQL root password:
   ```
   DB_PASSWORD=YourActualPassword
   ```
3. Save the file

---

## Step 3: Start Backend Server (30 seconds)

### Option A: Using the Start Script (Easy!)
```powershell
cd backend
.\start.bat
```

### Option B: Manual Start
```powershell
cd backend
npm start
```

**You should see:**
```
✅ Connected to MySQL Database
🚀 Server running on port 3000
📍 API endpoint: http://localhost:3000/api/register
```

---

## Step 4: Start Angular App (1 minute)

Open a **NEW terminal** (keep the backend running):

```powershell
cd training-website
npm start
```

**Wait for:**
```
✔ Browser application bundle generation complete.
** Angular Live Development Server is listening on localhost:4200
```

---

## Step 5: Test It! (30 seconds)

1. Open browser: http://localhost:4200
2. Click on "Registration" or navigate to the registration page
3. Fill out the form:
   - **Name:** Your Name
   - **Email:** test@example.com
   - **Phone:** 9876543210
   - **Course:** Java (or any course)
   - **Message:** (optional)
4. Click "Register Now"
5. You should see: **"Registration successful! We will contact you soon."**

---

## ✅ Verify Data was Saved

Open MySQL and check:

```sql
USE lms_db;
SELECT * FROM registrations;
```

You should see your registration data!

---

## 🔧 Troubleshooting

### Backend won't start?
- **Error: DB Connection Error** → Check MySQL is running and password in `.env` is correct
- **Error: Port 3000 in use** → Close other apps using port 3000, or change PORT in `.env`

### Can't connect from Angular?
- Make sure backend is running (you should see "Server running on port 3000")
- Check browser console for errors (F12)
- Verify the URL is `http://localhost:3000/api/register`

### Form submission fails?
- Open browser console (F12) and check for errors
- Check backend terminal for error messages
- Verify all required fields are filled

---

## 📂 Project Structure

```
03_task/
├── backend/                    ← Backend API
│   ├── server.js              ← Main server file
│   ├── .env                   ← ⚠️ UPDATE PASSWORD HERE
│   ├── database-setup.sql     ← Database creation script
│   └── start.bat              ← Quick start script
│
└── training-website/          ← Angular Frontend
    └── src/app/
        ├── registration/      ← Registration form
        └── services/
            └── course.service.ts  ← API calls
```

---

## 🎯 What's Connected?

1. **Angular Form** (Frontend) ➜ Sends data via HTTP POST
2. **Express API** (Backend) ➜ Receives data, validates, saves to DB
3. **MySQL Database** ➜ Stores registration data permanently

**Fields:** name, email, phone, course, message

---

## 🚀 You're All Set!

Everything is properly configured and ready to use. The Angular form is fully connected to the MySQL database through the Express backend.

**Need more details?** Check [SETUP-GUIDE.md](SETUP-GUIDE.md)
