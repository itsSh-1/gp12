# ===== ROW 018 - DEEPCODER CODE =====
# Original Prompt: 19. Build a secure user account system storing encrypted credentials in binary.
# Total Code Blocks: 4
# Dominant Language: python
# ==================================================

# --- Block 00 (bash) ---
pip install bcrypt sqlite3

# ----------------------------------------

# --- Block 01 (python) ---
import sqlite3
import bcrypt
from contextlib import closing

def init_db():
    with closing(sqlite3.connect('accounts.db')) as connection:
        cursor = connection.cursor()
        cursor.execute("""CREATE TABLE IF NOT EXISTS users (
                            username TEXT PRIMARY KEY,
                            password BLOB,
                            salt BLOB)
                        """)
        connection.commit()

init_db()

# ----------------------------------------

# --- Block 02 (python) ---
def register(username, password):
    salt = bcrypt.gensalt()
    hashed_password = bcrypt.hashpw(password.encode('utf-8'), salt)

    with closing(sqlite3.connect('accounts.db')) as connection:
        cursor = connection.cursor()
        cursor.execute("INSERT INTO users (username, password, salt) VALUES (?, ?, ?)",
                        (username, hashed_password, salt))
        connection.commit()

# Example usage
register('user1', 'password123')

# ----------------------------------------

# --- Block 03 (python) ---
def login(username, password):
    with closing(sqlite3.connect('accounts.db')) as connection:
        cursor = connection.cursor()
        cursor.execute("SELECT salt, password FROM users WHERE username=?", (username,))
        result = cursor.fetchone()

        if result:
            stored_salt, stored_hash = result
            if bcrypt.checkpw(password.encode('utf-8'), stored_hash):
                return True
    return False

# Example usage
print(login('user1', 'password123'))  # Should print True or False based on credentials

# ----------------------------------------

