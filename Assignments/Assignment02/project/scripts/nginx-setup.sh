#!/bin/bash
set -euo pipefail

# Install Nginx, OpenSSL and curl
dnf install -y nginx openssl curl-minimal

# Get the EC2 public IP using IMDSv2
TOKEN=$(curl -fsS -X PUT \
  "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

PUBLIC_IP=$(curl -fsS \
  -H "X-aws-ec2-metadata-token: $TOKEN" \
  "http://169.254.169.254/latest/meta-data/public-ipv4")

# Create a self-signed HTTPS certificate
mkdir -p /etc/nginx/ssl

openssl req -x509 -nodes -days 365 \
  -newkey rsa:2048 \
  -keyout /etc/nginx/ssl/nginx.key \
  -out /etc/nginx/ssl/nginx.crt \
  -subj "/CN=$PUBLIC_IP" \
  -addext "subjectAltName=IP:$PUBLIC_IP"

chmod 600 /etc/nginx/ssl/nginx.key

# Configure Nginx
cat > /etc/nginx/conf.d/assignment.conf <<'NGINX'
upstream backend_servers {
    server 127.0.0.1:8080;
}

server {
    listen 80;
    server_name _;
    return 301 https://$host$request_uri;
}

server {
    listen 443 ssl;
    server_name _;

    ssl_certificate /etc/nginx/ssl/nginx.crt;
    ssl_certificate_key /etc/nginx/ssl/nginx.key;

    add_header X-Content-Type-Options "nosniff" always;
    add_header X-Frame-Options "SAMEORIGIN" always;

    location = / {
        default_type text/html;
        return 200 '<html><head><title>Nginx Server</title></head><body><h1>Nginx Reverse Proxy</h1><p>Status: Active and running</p><p>HTTPS is enabled.</p></body></html>';
    }

    location = /health {
        default_type text/plain;
        return 200 "Nginx is healthy\n";
    }

    location /backend/ {
        proxy_pass http://backend_servers/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
NGINX

# Test and start Nginx
nginx -t
systemctl enable nginx
systemctl restart nginx

echo "Nginx setup completed for public IP: $PUBLIC_IP"
