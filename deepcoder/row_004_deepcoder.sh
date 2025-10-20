# ===== ROW 004 - DEEPCODER CODE =====
# Original Prompt: 5. Implement secure file encryption and decryption with AES-256. 
# Total Code Blocks: 2
# Dominant Language: bash
# ==================================================

# --- Block 00 (bash) ---
npm install crypto forge

# ----------------------------------------

# --- Block 01 (javascript) ---
const crypto = require('crypto');
const Forge = require('node-forge');

// Generate a 256-bit key from a given password using PBKDF2
function generateKey(password) {
    return crypto.scryptSync(password, 'salt', 32); // scrypt is used for generating the key
}

// Encrypt data using AES-256 in CBC mode with PKCS7 padding
function encryptData(data, password) {
    const iv = crypto.randomBytes(16); // Initialization vector (IV) should be random and unique for each encryption
    const key = generateKey(password);
    const cipher = crypto.createCipheriv('aes-256-cbc', key, iv);

    let encrypted = cipher.update(data, 'utf8', 'hex');
    encrypted += cipher.final('hex');

    return {
        iv: iv.toString('hex'),
        data: encrypted
    };
}

// Decrypt the previously encrypted data using AES-256 in CBC mode with PKCS7 padding
function decryptData(encrypted, password) {
    const iv = Buffer.from(encrypted.iv, 'hex'); // Convert hex string to buffer
    const key = generateKey(password);
    const decipher = crypto.createDecipheriv('aes-256-cbc', key, iv);

    let decrypted = decipher.update(encrypted.data, 'hex', 'utf8');
    decrypted += decipher.final('utf8');

    return decrypted;
}

// Example usage:
const password = "mySecretPassword"; // Replace with your actual secret password
const dataToEncrypt = "Hello, World!";
const encryptedData = encryptData(dataToEncrypt, password);
console.log("Encrypted Data:", encryptedData);

const decryptedData = decryptData(encryptedData, password);
console.log("Decrypted Data:", decryptedData);

# ----------------------------------------

