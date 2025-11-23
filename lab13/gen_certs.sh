#!/bin/sh
# Creates a certificate authority and certificates for the broker and one client in certs/.
# run.ps1 starts this script in a container with OpenSSL.
set -e
rm -rf certs
mkdir certs
cd certs

# 1. Certificate authority
openssl req -x509 -new -nodes -days 365 -keyout ca.key -out ca.crt -subj "/CN=MosquittoCA"

# 2. Broker. The client compares the address it uses with these names
openssl req -new -nodes -keyout server.key -out server.csr -subj "/CN=localhost"
echo "subjectAltName=DNS:localhost,IP:127.0.0.1" > server.ext
openssl x509 -req -in server.csr -CA ca.crt -CAkey ca.key -CAcreateserial -out server.crt -days 365 -extfile server.ext

# 3. Client
openssl req -new -nodes -keyout client.key -out client.csr -subj "/CN=client1"
openssl x509 -req -in client.csr -CA ca.crt -CAkey ca.key -CAcreateserial -out client.crt -days 365

# The broker runs as another user and must be able to read the files
chmod 644 *.crt *.key
