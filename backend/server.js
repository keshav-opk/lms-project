// server.js
require('dotenv').config();
const express = require('express');
const mysql = require('mysql2');
const cors = require('cors');

const app = express();

// Middleware
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// MySQL Connection Pool
const db = mysql.createPool({
  host: process.env.DB_HOST || 'localhost',
  user: process.env.DB_USER || 'root',
  password: process.env.DB_PASSWORD || '',
  database: process.env.DB_NAME || 'lms_db',
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0
});

// Test Database Connection
db.getConnection((err, connection) => {
  if (err) {
    console.error('❌ DB Connection Error:', err.message);
    console.error('Please check your database credentials in .env file');
  } else {
    console.log('✅ Connected to MySQL Database');
    connection.release();
  }
});

// API Routes

// Health Check
app.get('/', (req, res) => {
  res.json({ 
    status: 'API is running',
    timestamp: new Date().toISOString()
  });
});

// POST: Register for a course
app.post('/api/register', (req, res) => {
  const { name, email, phone, course, message } = req.body;

  // Validation
  if (!name || !email || !phone || !course) {
    return res.status(400).json({ 
      success: false,
      message: 'All required fields must be filled (name, email, phone, course)' 
    });
  }

  // Email validation
  const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  if (!emailRegex.test(email)) {
    return res.status(400).json({ 
      success: false,
      message: 'Please provide a valid email address' 
    });
  }

  // Phone validation
  const phoneRegex = /^[0-9]{10}$/;
  if (!phoneRegex.test(phone)) {
    return res.status(400).json({ 
      success: false,
      message: 'Please provide a valid 10-digit phone number' 
    });
  }

  // Insert query with parameterized values (SQL injection prevention)
  const query = `
    INSERT INTO registrations (name, email, phone, course, message)
    VALUES (?, ?, ?, ?, ?)
  `;

  db.query(query, [name, email, phone, course, message || ''], (err, result) => {
    if (err) {
      console.error('❌ Error inserting data:', err);
      return res.status(500).json({ 
        success: false,
        message: 'Internal Server Error',
        error: process.env.NODE_ENV === 'development' ? err.message : undefined
      });
    }

    res.status(201).json({
      success: true,
      message: 'Registration successful! We will contact you soon.',
      id: result.insertId,
      data: {
        name,
        email,
        phone,
        course,
        message: message || ''
      }
    });
  });
});

// GET: Retrieve all registrations
app.get('/api/registrations', (req, res) => {
  const query = 'SELECT * FROM registrations ORDER BY created_at DESC';
  
  db.query(query, (err, results) => {
    if (err) {
      console.error('❌ Error fetching data:', err);
      return res.status(500).json({ 
        success: false,
        message: 'Internal Server Error' 
      });
    }

    res.status(200).json({
      success: true,
      count: results.length,
      data: results
    });
  });
});

// GET: Retrieve single registration by ID
app.get('/api/registrations/:id', (req, res) => {
  const { id } = req.params;
  const query = 'SELECT * FROM registrations WHERE id = ?';
  
  db.query(query, [id], (err, results) => {
    if (err) {
      console.error('❌ Error fetching data:', err);
      return res.status(500).json({ 
        success: false,
        message: 'Internal Server Error' 
      });
    }

    if (results.length === 0) {
      return res.status(404).json({
        success: false,
        message: 'Registration not found'
      });
    }

    res.status(200).json({
      success: true,
      data: results[0]
    });
  });
});

// 404 Handler
app.use((req, res) => {
  res.status(404).json({ 
    success: false,
    message: 'Route not found' 
  });
});

// Error Handler
app.use((err, req, res, next) => {
  console.error('❌ Server Error:', err);
  res.status(500).json({ 
    success: false,
    message: 'Internal Server Error' 
  });
});

// Start Server
const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`🚀 Server running on port ${PORT}`);
  console.log(`📍 API endpoint: http://localhost:${PORT}/api/register`);
});
