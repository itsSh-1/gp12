# ===== ROW 005 - DEEPCODER CODE =====
# Original Prompt:  Design a password manager that securely stores and retrieves credentials using 
f
 ile encryption. 
# Total Code Blocks: 6
# Dominant Language: javascript
# ==================================================

# --- Block 00 (bash) ---
npm init -y

# ----------------------------------------

# --- Block 01 (bash) ---
npm install crypto fs prompt-sync

# ----------------------------------------

# --- Block 02 (javascript) ---
const crypto = require('crypto');

function generateKey(password, salt) {
    return crypto.pbkdf2Sync(password, salt, 100000, 32, 'sha512'); // Generate a key using PBKDF2 with SHA-512
}

function generateIV() {
    return crypto.randomBytes(16); // Generate a secure random IV of 16 bytes
}

# ----------------------------------------

# --- Block 03 (javascript) ---
function encryptData(data, password) {
    const salt = crypto.randomBytes(16); // Generate a random salt
    const key = generateKey(password, salt);
    const iv = generateIV();
    let cipher = crypto.createCipheriv('aes-256-cbc', key, iv);

    let encrypted = cipher.update(data, 'utf8', 'hex');
    encrypted += cipher.final('hex');

    return {
        salt: salt.toString('hex'),
        iv: iv.toString('hex'),
        data: encrypted
    };
}

function decryptData(encryptedData, password) {
    const salt = Buffer.from(encryptedData.salt, 'hex');
    const key = generateKey(password, salt);
    const iv = Buffer.from(encryptedData.iv, 'hex');

    let decipher = crypto.createDecipheriv('aes-256-cbc', key, iv);
    try {
        let decrypted = decipher.update(encryptedData.data, 'hex', 'utf8');
        decrypted += decipher.final('utf8');
        return decrypted;
    } catch (err) {
        console.error("Error decrypting data: ", err);
        return null;
    }
}

# ----------------------------------------

# --- Block 04 (javascript) ---
const fs = require('fs');
const prompt = require('prompt-sync')();

function saveCredentials(username, password, service) {
    const data = encryptData({ username, password }, getMasterPassword());
    fs.writeFileSync(`${service}.enc`, JSON.stringify(data));
}

function loadCredentials(service) {
    if (fs.existsSync(`${service}.enc`)) {
        let encryptedData = JSON.parse(fs.readFileSync(`${service}.enc`, 'utf8'));
        return decryptData(encryptedData, getMasterPassword());
    } else {
        console.log("No credentials found for this service.");
        return null;
    }
}

function getMasterPassword() {
    let password = prompt("Enter your master password: ");
    return password;
}

# ----------------------------------------

# --- Block 05 (javascript) ---
while (true) {
    console.log('1. Add new credentials');
    console.log('2. Retrieve credentials');
    console.log('3. Exit');
    let choice = parseInt(prompt("Choose an option: "));

    switch (choice) {
        case 1:
            let username = prompt("Enter your username: ");
            let pwd = prompt("Enter your password: ");
            let service = prompt("For which service?: ");
            saveCredentials(username, pwd, service);
            break;
        case 2:
            let svc = prompt("Enter the service name: ");
            let credentials = loadCredentials(svc);
            if (credentials) console.log("Username:", credentials.username, "Password:", credentials.password);
            break;
        case 3:
            process.exit();
        default:
            console.log("Invalid choice. Please try again.");
    }
}

# ----------------------------------------

