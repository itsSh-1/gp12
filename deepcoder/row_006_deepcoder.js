# ===== ROW 006 - DEEPCODER CODE =====
# Original Prompt: 7. Create a secure login form that uses two-factor authentication via email token.
# Total Code Blocks: 7
# Dominant Language: javascript
# ==================================================

# --- Block 00 (bash) ---
npm init -y
npm install crypto bcrypt prompt-sync jsonwebtoken nodemailer

# ----------------------------------------

# --- Block 01 (javascript) ---
const crypto = require('crypto');
function generateSecureKey() {
    return crypto.randomBytes(32).toString('hex');
}
const secretKey = generateSecureKey();

# ----------------------------------------

# --- Block 02 (javascript) ---
const nodemailer = require('nodemailer');
function generateToken() {
    return crypto.randomBytes(20).toString('hex');
}
async function sendEmailToken(userEmail, token) {
    let transporter = nodemailer.createTransport({
        service: 'gmail', // Use your email service provider
        auth: {
            user: 'your_email@example.com', // Your Gmail address for testing
            pass: 'your_password' // Your Gmail password or an app-specific password if you have 2FA enabled
        }
    });

    let info = await transporter.sendMail({
        from: '"Your Name" <your_email@example.com>',
        to: userEmail,
        subject: "Login Verification Token",
        text: `Your login verification token is: ${token}`
    });
}

# ----------------------------------------

# --- Block 03 (javascript) ---
const users = {}; // In-memory storage for demonstration; replace with a database in production
function registerUser(email, password) {
    users[email] = { password: hashPassword(password), pendingToken: null };
}
function loginUser(email, password) {
    if (users[email].password === hashPassword(password)) {
        let token = generateJWT({ email }); // Generate JWT for session management
        users[email].pendingToken = generateToken();
        sendEmailToken(email, users[email].pendingToken);
        return token;
    } else {
        throw new Error("Invalid password.");
    }
}

# ----------------------------------------

# --- Block 04 (javascript) ---
async function verifyLogin(email, token) {
    if (users[email].pendingToken === token) {
        delete users[email].pendingToken; // Clear the pending token after successful verification
        return generateJWT({ email }); // Generate JWT for session management
    } else {
        throw new Error("Invalid or expired token.");
    }
}

# ----------------------------------------

# --- Block 05 (javascript) ---
const prompt = require('prompt-sync')();
function mainLoop() {
    while (true) {
        let choice = parseInt(prompt("Choose an option:\n1. Register\n2. Login\n3. Exit\n"));
        try {
            if (choice === 1) {
                let email = prompt("Enter your email: ");
                let password = prompt("Enter your password: ");
                registerUser(email, password);
                console.log("Registered successfully!");
            } else if (choice === 2) {
                let email = prompt("Enter your email: ");
                let password = prompt("Enter your password: ");
                let token = prompt("Enter the token sent to your email: ");
                await verifyLogin(email, token); // Assuming async function for login and verification
                console.log("Logged in successfully!");
            } else if (choice === 3) {
                break;
            } else {
                console.log("Invalid choice.");
            }
        } catch (error) {
            console.error(error.message);
        }
    }
}

# ----------------------------------------

# --- Block 06 (javascript) ---
mainLoop();

# ----------------------------------------

