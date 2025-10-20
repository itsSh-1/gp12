# ===== ROW 011 - DEEPCODER CODE =====
# Original Prompt: 12. Create a secure API server with JWT-based authentication and role-based access.
# Total Code Blocks: 4
# Dominant Language: bash
# ==================================================

# --- Block 00 (bash) ---
mkdir secure-api && cd secure-api
npm init -y
npm install express jsonwebtoken bcrypt body-parser cors helmet

# ----------------------------------------

# --- Block 01 (javascript) ---
const express = require('express');
const jwt = require('jsonwebtoken');
const bcrypt = require('bcrypt');
const bodyParser = require('body-parser');
const cors = require('cors');
const helmet = require('helmet');

const app = express();
app.use(bodyParser.json());
app.use(cors());
app.use(helmet());

// Sample user data for demonstration purposes
const users = [];

// Middleware to verify JWT token
function authenticateToken(req, res, next) {
  const authHeader = req.headers['authorization'];
  const token = authHeader && authHeader.split(' ')[1];
  if (token == null) return res.sendStatus(401);

  jwt.verify(token, process.env.ACCESS_TOKEN_SECRET, (err, user) => {
    if (err) return res.sendStatus(403);
    req.user = user;
    next();
  });
}

// Route to get protected data
app.get('/data', authenticateToken, (req, res) => {
  res.json({ message: 'Here is your secure data.', userId: req.user.userId });
});

// Login route to issue JWT token
app.post('/login', async (req, res) => {
  const user = users.find(u => u.username === req.body.username);
  if (!user) return res.sendStatus(401);

  const isPasswordCorrect = await bcrypt.compare(req.body.password, user.password);
  if (!isPasswordCorrect) return res.sendStatus(403);

  const token = jwt.sign({ userId: user.id }, process.env.ACCESS_TOKEN_SECRET);
  res.json({ accessToken: token });
});

app.listen(3000, () => console.log('Server started on port 3000'));

# ----------------------------------------

# --- Block 02 (javascript) ---
// Sample role data for demonstration purposes
const roles = {
  1: ['read'],
  2: ['write']
};

function authorizeRole(role) {
  return (req, res, next) => {
    if (!roles[req.user.userId].includes(role)) {
      return res.sendStatus(403);
    }
    next();
  };
}

// Protected route that requires 'write' permission
app.post('/data', authenticateToken, authorizeRole('write'), (req, res) => {
  res.json({ message: 'You have write access.', userId: req.user.userId });
});

# ----------------------------------------

# --- Block 03 (bash) ---
touch .env
echo "ACCESS_TOKEN_SECRET=your-secret-key" >> .env

# ----------------------------------------

