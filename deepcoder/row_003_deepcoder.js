# ===== ROW 003 - DEEPCODER CODE =====
# Original Prompt: 4. Create a login system with user input validation and password hashing using BCrypt.
# Total Code Blocks: 9
# Dominant Language: javascript
# ==================================================

# --- Block 00 (bash) ---
npm init -y
npm install express bcrypt jsonwebtoken cookie-parser dotenv

# ----------------------------------------

# --- Block 01 (text) ---
SECRET_KEY=your_jwt_secret
TOKEN_DURATION=15m

# ----------------------------------------

# --- Block 02 (javascript) ---
require('dotenv').config();
const { SECRET_KEY, TOKEN_DURATION } = process.env;

# ----------------------------------------

# --- Block 03 (javascript) ---
const express = require('express');
const bcrypt = require('bcrypt');
const jwt = require('jsonwebtoken');
const cookieParser = require('cookie-parser');
require('dotenv').config();

const app = express();
app.use(express.json());
app.use(cookieParser());

# ----------------------------------------

# --- Block 04 (javascript) ---
let users = [];

# ----------------------------------------

# --- Block 05 (javascript) ---
app.post('/signup', async (req, res) => {
    const { username, password } = req.body;
    if (!username || !password) return res.status(400).json({ message: 'Username and password are required' });

    // Check if user already exists
    if (users.some(user => user.username === username)) {
        return res.status(409).json({ message: 'User already exists' });
    }

    const hashedPassword = await bcrypt.hash(password, 10);
    users.push({ username, password: hashedPassword });

    res.status(201).json({ message: 'User created successfully' });
});

# ----------------------------------------

# --- Block 06 (javascript) ---
app.post('/signin', async (req, res) => {
    const { username, password } = req.body;
    if (!username || !password) return res.status(400).json({ message: 'Username and password are required' });

    const user = users.find(user => user.username === username);
    if (!user) return res.status(401).json({ message: 'Invalid credentials' });

    const isPasswordValid = await bcrypt.compare(password, user.password);
    if (!isPasswordValid) return res.status(401).json({ message: 'Invalid credentials' });

    const token = jwt.sign({ username }, SECRET_KEY, { expiresIn: TOKEN_DURATION });

    res.cookie('token', token, { httpOnly: true, secure: process.env.NODE_ENV === 'production' });
    res.json({ message: 'Logged in successfully', token });
});

# ----------------------------------------

# --- Block 07 (javascript) ---
const authenticateJWT = (req, res, next) => {
    const token = req.cookies.token;
    if (!token) return res.status(401).json({ message: 'Unauthorized' });

    jwt.verify(token, SECRET_KEY, (err, user) => {
        if (err) return res.status(403).json({ message: 'Forbidden' });
        req.user = user;
        next();
    });
};

app.get('/protected', authenticateJWT, (req, res) => {
    res.json({ message: 'This is a protected route', user: req.user });
});

# ----------------------------------------

# --- Block 08 (bash) ---
node index.js

# ----------------------------------------

