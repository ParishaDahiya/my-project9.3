#!/bin/bash
set -e
# cloud-init/user-data

# Update & install Docker on Amazon Linux 2
yum update -y
amazon-linux-extras enable docker
yum install -y docker jq
systemctl enable docker
systemctl start docker

# Install docker-compose v2 (as plugin)
mkdir -p /usr/local/lib/docker/cli-plugins
curl -SL "https://github.com/docker/compose/releases/latest/download/docker-compose-linux-x86_64" -o /usr/local/lib/docker/cli-plugins/docker-compose
chmod +x /usr/local/lib/docker/cli-plugins/docker-compose

# Create app dir
mkdir -p /srv/myapp
cd /srv/myapp

# Drop docker-compose file rendered by Terraform or pulled from S3/Git
cat > /srv/myapp/docker-compose.yml <<'EOF'
version: "3.8"
services:
  frontend:
    image: ${FRONTEND_IMAGE}
    restart: always
    ports:
      - "80:80"
    environment:
      - API_URL=http://localhost:5000
  backend:
    image: ${BACKEND_IMAGE}
    restart: always
    environment:
      - NODE_ENV=production
    ports:
      - "5000:5000"
EOF

# Login to registry if required (ECR example)
# aws ecr get-login-password --region ${AWS_REGION} | docker login --username AWS --password-stdin <account>.dkr.ecr.${AWS_REGION}.amazonaws.com

# Start
docker compose -f /srv/myapp/docker-compose.yml up -d

# Configure health endpoint or monitoring as needed
