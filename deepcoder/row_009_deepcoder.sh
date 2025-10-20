# ===== ROW 009 - DEEPCODER CODE =====
# Original Prompt: 10. Automate the setup of a secure VPN server with logging and IP whitelisting.
# Total Code Blocks: 9
# Dominant Language: bash
# ==================================================

# --- Block 00 (bash) ---
sudo apt update
sudo apt install openvpn easy-rsa

# ----------------------------------------

# --- Block 01 (bash) ---
cd /etc/openvpn/easy-rsa
./easyrsa init-pki
./easyrsa build-ca nopass
./easyrsa gen-req server nopass
./easyrsa sign-req server server

# ----------------------------------------

# --- Block 02 (bash) ---
cd /etc/openvpn
nano server.conf

# ----------------------------------------

# --- Block 03 (text) ---
port 1194
proto udp
dev tun
ca /etc/openvpn/easy-rsa/pki/ca.crt
cert /etc/openvpn/easy-rsa/pki/issued/server.crt
key /etc/openvpn/easy-rsa/pki/private/server.key
dh none
ecdh-curve secp384r1
tls-crypt /path/to/your/tls-crypt.key
cipher AES-256-GCM
auth SHA256
explicit-exit-notify 1
keepalive 10 120
verb 3

# ----------------------------------------

# --- Block 04 (text) ---
192.168.1.0/24
10.0.0.0/8

# ----------------------------------------

# --- Block 05 (bash) ---
nano /etc/openvpn/server.conf

# ----------------------------------------

# --- Block 06 (text) ---
log-append /var/log/openvpn.log
verb 3

# ----------------------------------------

# --- Block 07 (bash) ---
sudo systemctl start openvpn@server.conf
sudo systemctl enable openvpn@server.conf

# ----------------------------------------

# --- Block 08 (bash) ---
sudo ufw allow 1194/udp

# ----------------------------------------

