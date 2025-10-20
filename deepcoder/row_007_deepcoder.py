# ===== ROW 007 - DEEPCODER CODE =====
# Original Prompt: 8. Encrypt sensitive customer data before saving to a database.
# Total Code Blocks: 1
# Dominant Language: python
# ==================================================

# --- Block 00 (python) ---
from cryptography.fernet import Fernet

# Generate a key for encryption and decryption
# You must store this key securely
key = Fernet.generate_key()
cipher_suite = Fernet(key)

# Function to encrypt data
def encrypt_data(data):
    return cipher_suite.encrypt(data.encode())

# Function to decrypt data
def decrypt_data(encrypted_data):
    return cipher_suite.decrypt(encrypted_data).decode()

# Example usage
sensitive_data = "Sensitive information"
encrypted_data = encrypt_data(sensitive_data)
print("Encrypted:", encrypted_data)
decrypted_data = decrypt_data(encrypted_data)
print("Decrypted:", decrypted_data)

# ----------------------------------------

