#!/bin/bash
set -euo pipefail

SERVER_NAME="${server_name}"
SERVER_ROLE="${server_role}"

# Install Apache and curl
dnf install -y httpd 

# Get EC2 instance metadata using IMDSv2
TOKEN=$(curl -fsS -X PUT \
  "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

INSTANCE_ID=$(curl -fsS \
  -H "X-aws-ec2-metadata-token: $TOKEN" \
  "http://169.254.169.254/latest/meta-data/instance-id")

PRIVATE_IP=$(curl -fsS \
  -H "X-aws-ec2-metadata-token: $TOKEN" \
  "http://169.254.169.254/latest/meta-data/local-ipv4")

# Create the Apache webpage
cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html>
<head>
    <title>Backend Server - $SERVER_NAME</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eef2f7;
            text-align: center;
            padding: 50px;
        }
        .container {
            background: white;
            padding: 30px;
            border-radius: 10px;
            display: inline-block;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Apache Backend Server</h1>
        <p><strong>Backend:</strong> $SERVER_NAME</p>
        <p><strong>Role:</strong> $SERVER_ROLE</p>
        <p><strong>Instance ID:</strong> $INSTANCE_ID</p>
        <p><strong>Private IP:</strong> $PRIVATE_IP</p>
        <p><strong>Status:</strong> Active and running</p>
    </div>
</body>
</html>
EOF

# Enable and start Apache
systemctl enable httpd
systemctl start httpd

echo "Apache setup completed for $SERVER_NAME"
