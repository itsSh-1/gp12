# ===== ROW 020 - DEEPCODER CODE =====
# Original Prompt: 21. Develop a full HTTPS server with IP-based blocking and session tracking.
# Total Code Blocks: 2
# Dominant Language: bash
# ==================================================

# --- Block 00 (bash) ---
pip install flask flask-sslify pyopenssl

# ----------------------------------------

# --- Block 01 (python) ---
from flask import Flask, request, session, redirect, url_for, render_template_string
from flask_sslify import SSLify
import os

app = Flask(__name__)
# Generate a secure secret key for sessions (this should be stored securely in production)
app.secret_key = os.urandom(24)
SSLify(app)  # Enforces HTTPS

# Example IP blacklist (for demonstration purposes only; use a real database or service in production)
blacklist = set()

@app.before_request
def check_blacklist():
    if request.remote_addr in blacklist:
        return "Your IP is blacklisted.", 403

@app.route('/')
def index():
    if 'visits' not in session:
        session['visits'] = 0
    session['visits'] += 1
    visits = session['visits']
    return f"Hello, you have visited this page {visits} times. <a href='/logout'>Logout</a>"

@app.route('/login')
def login():
    session['logged_in'] = True
    return redirect(url_for('index'))

@app.route('/logout')
def logout():
    session.pop('logged_in', None)
    return redirect(url_for('index'))

# Example IP blacklist management (this is for demonstration only; use a real service in production)
@app.route('/blacklist/<ip>')
def add_to_blacklist(ip):
    blacklist.add(ip)
    return f"Added {ip} to the blacklist."

if __name__ == '__main__':
    app.run()

# ----------------------------------------

