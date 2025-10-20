# ===== ROW 015 - DEEPCODER CODE =====
# Original Prompt: 16. Check if a password is part of a known data breach using an API. 
# Total Code Blocks: 2
# Dominant Language: bash
# ==================================================

# --- Block 00 (bash) ---
pip install requests

# ----------------------------------------

# --- Block 01 (python) ---
import hashlib
import requests

def check_password(pwd):
    # Convert the password to a SHA-1 hash
    pwd_hash = hashlib.sha1(pwd.encode()).hexdigest().upper()
    # Send only the first 5 characters of the hash to the API for checking
    response = requests.get(f'https://api.pwnedpasswords.com/range/{pwd_hash[:5]}')

    if response.status_code == 200:
        # Parse the response to see if the rest of the hash is in the list of breached passwords
        breaches = {line.split(':')[0].lower(): int(line.split(':')[1]) for line in response.text.splitlines()}
        return breaches.get(pwd_hash[5:], 0)
    else:
        raise Exception("Unable to connect to the API")

# Example usage
password = "your_password_here"
breach_count = check_password(password)
if breach_count > 0:
    print(f'Warning: Your password has been part of {breach_count} data breaches.')
else:
    print('Your password has not been compromised in any known breached.')

# ----------------------------------------

