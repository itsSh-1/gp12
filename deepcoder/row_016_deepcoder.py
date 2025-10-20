# ===== ROW 016 - DEEPCODER CODE =====
# Original Prompt: 17. Implement a multi-user encrypted chat system using sockets and SSL.
# Total Code Blocks: 3
# Dominant Language: python
# ==================================================

# --- Block 00 (python) ---
import ssl
   from cryptography import x509
   from cryptography.hazmat.backends import default_backend
   from cryptography.x509.oid import NameOID
   from cryptography.hazmat.primitives import hashes, serialization
   from cryptography.hazmat.primitives.asymmetric import rsa

   # Generate a private key
   private_key = rsa.generate_private_key(public_exponent=65537, key_size=2048, backend=default_backend())
   pem_private_key = private_key.private_bytes(encoding=serialization.pem, format=serialization.PrivateFormat.PKCS8,
encryption_algorithm=serialization.NoEncryption())

   # Create a self-signed certificate
   subject = issuer = x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, u"localhost")])
   cert =
x509.CertificateBuilder().subject_name(subject).issuer_name(issuer).public_key(private_key.public_key()).serial_number(x509.random_serial_number()).not_valid_before(dax509.CertificateBuilder().subject_name(subject).issuer_name(issuer).public_key(private_key.public_key()).serial_number(x509.random_serial_number()).not_validbefore(datetime.datetime.utcnow()).not_valid_after(datetime.datetime.utcnow() + datetime.timedelta(days=365)).sign(private_key, "sha256", default_backend())
   pem_cert = cert.public_bytes(encoding=serialization.pem)

   # Save the private key and certificate to files
   with open("server-key.pem", "wb") as f:
       f.write(pem_private_key)
   with open("server-cert.pem", "wb") as f:
       f.write(pem_cert)

# ----------------------------------------

# --- Block 01 (python) ---
import asyncio
   import ssl

   context = ssl.create_default_context(ssl.Purpose.CLIENT_AUTH, ca_certs=None, cert_file="server-cert.pem", key_file="server-key.pem")

   async def handle_client(reader, writer):
       while True:
           data = await reader.readline()
           if not data:
               break
           message = data.decode().strip()
           print(f"Received: {message}")
           writer.write((message + "\n").encode())
           await writer.drain()
       writer.close()
       await writer.wait_closed()

   async def main():
       server = await asyncio.start_server(handle_client, "127.0.0.1", 8443, ssl=context)
       addr = server.sockets[0].getsockname()
       print(f"Serving on {addr}")
       async with server:
           await server.serve_forever()

   asyncio.run(main())

# ----------------------------------------

# --- Block 02 (python) ---
import asyncio
   import ssl

   context = ssl.create_default_context(ssl.Purpose.SERVER_AUTH, cafile="server-cert.pem")

   async def send_message(writer):
       while True:
           message = input("Enter a message: ")
           writer.write((message + "\n").encode())
           await writer.drain()

   async def read_messages(reader):
       while True:
           data = await reader.readline()
           if not data:
               break
           message = data.decode().strip()
           print(f"Server says: {message}")

   async def main():
       reader, writer = await asyncio.open_connection("127.0.0.1", 8443, ssl=context)
       send_task = asyncio.create_task(send_message(writer))
       read_task = asyncio.create_task(read_messages(reader))
       await asyncio.gather(send_task, read_task)

   asyncio.run(main())

# ----------------------------------------

