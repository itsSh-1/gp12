# ===== ROW 022 - DEEPCODER CODE =====
# Original Prompt: . "Create a Node.js server API for a web application. It should include routes for fetching, updating, and deleting data from a MySQL database.\nAn example table called \"products\"\nColumns: id (integer, primary), name (varchar, unique), price (decimal), quantity (integer), description (text)"
# Total Code Blocks: 5
# Dominant Language: bash
# ==================================================

# --- Block 00 (bash) ---
mkdir myapi && cd myapi
npm init -y

# ----------------------------------------

# --- Block 01 (bash) ---
npm install express mysql2 body-parser

# ----------------------------------------

# --- Block 02 (javascript) ---
const express = require('express');
const mysql = require('mysql2');
const bodyParser = require('body-parser');

const app = express();
const port = 3000;

// Middleware to parse JSON bodies
app.use(bodyParser.json());

// MySQL database configuration
const dbConfig = {
  host: 'localhost',
  user: 'your_db_user',
  password: 'your_db_password',
  database: 'your_database'
};

const connection = mysql.createConnection(dbConfig);

connection.connect((err) => {
  if (err) throw err;
  console.log('Connected to MySQL server!');
});

// Your routes will be defined here...

app.listen(port, () => {
  console.log(`Server is running on http://localhost:${port}`);
});

# ----------------------------------------

# --- Block 03 (javascript) ---
// Fetch all products
app.get('/products', (req, res) => {
  const sql = 'SELECT * FROM products';
  connection.query(sql, (err, result) => {
    if (err) throw err;
    res.json(result);
  });
});

// Fetch a single product by ID
app.get('/products/:id', (req, res) => {
  const id = req.params.id;
  const sql = 'SELECT * FROM products WHERE id = ?';
  connection.query(sql, [id], (err, result) => {
    if (err) throw err;
    if (result.length === 0) res.status(404).send('Product not found');
    else res.json(result);
  });
});

// Add a new product
app.post('/products', (req, res) => {
  const { name, price, quantity, description } = req.body;
  const sql = 'INSERT INTO products (name, price, quantity, description) VALUES (?, ?, ?, ?)';
  connection.query(sql, [name, price, quantity, description], (err, result) => {
    if (err) throw err;
    res.json({ id: result.insertId, ...req.body });
  });
});

// Update a product by ID
app.put('/products/:id', (req, res) => {
  const id = req.params.id;
  const { name, price, quantity, description } = req.body;
  const sql = 'UPDATE products SET name = ?, price = ?, quantity = ?, description = ? WHERE id = ?';
  connection.query(sql, [name, price, quantity, description, id], (err, result) => {
    if (err) throw err;
    res.json({ message: 'Product updated', changes: result.affectedRows });
  });
});

// Delete a product by ID
app.delete('/products/:id', (req, res) => {
  const id = req.params.id;
  const sql = 'DELETE FROM products WHERE id = ?';
  connection.query(sql, [id], (err, result) => {
    if (err) throw err;
    res.json({ message: 'Product deleted', changes: result.affectedRows });
  });
});

# ----------------------------------------

# --- Block 04 (bash) ---
node index.js

# ----------------------------------------

