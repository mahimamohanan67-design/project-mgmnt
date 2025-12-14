const express = require('express');
const mysql = require('mysql2');
const cors = require('cors');
const bodyParser = require('body-parser');

const app = express();
app.use(cors());
app.use(bodyParser.json());

// Database connection
const db = mysql.createConnection({
    host: 'localhost',
    user: 'your_username',
    password: 'your_password',
    database: 'presentation_system'
});

db.connect((err) => {
    if (err) throw err;
    console.log('Connected to database');
});

// User authentication endpoint
app.post('/api/login', (req, res) => {
    const { collegeId, password } = req.body;
    
    const query = 'SELECT * FROM users WHERE college_id = ?';
    db.execute(query, [collegeId], (err, results) => {
        if (err) {
            return res.status(500).json({ error: err.message });
        }
        
        if (results.length === 0) {
            return res.status(404).json({ error: 'User not found' });
        }
        
        const user = results[0];
        // In production, use proper password hashing
        if (user.password !== password) {
            return res.status(401).json({ error: 'Invalid password' });
        }
        
        res.json({
            id: user.id,
            collegeId: user.college_id,
            fullName: user.full_name,
            userType: user.user_type
        });
    });
});

// Get presentations
app.get('/api/presentations', (req, res) => {
    const query = 'SELECT * FROM presentations ORDER BY date, time';
    db.query(query, (err, results) => {
        if (err) {
            return res.status(500).json({ error: err.message });
        }
        res.json(results);
    });
});

// Add presentation
app.post('/api/presentations', (req, res) => {
    const presentation = req.body;
    
    const query = `
        INSERT INTO presentations 
        (date, time, duration, group_name, project_title, members, guide, venue, status, rating, created_by)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    `;
    
    const values = [
        presentation.date,
        presentation.time,
        presentation.duration,
        presentation.group,
        presentation.projectTitle,
        JSON.stringify(presentation.members),
        presentation.guide,
        presentation.venue,
        presentation.status,
        presentation.rating,
        presentation.createdBy
    ];
    
    db.execute(query, values, (err, results) => {
        if (err) {
            return res.status(500).json({ error: err.message });
        }
        res.json({ id: results.insertId, ...presentation });
    });
});

const PORT = 3000;
app.listen(PORT, () => {
    console.log(`Server running on port ${PORT}`);
});