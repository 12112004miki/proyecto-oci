#!/bin/bash

# Actualizar sistema
apt-get update
apt-get upgrade -y

# Instalar dependencias
apt-get install -y \
    apt-transport-https \
    ca-certificates \
    curl \
    gnupg \
    lsb-release \
    software-properties-common

# Agregar repositorio oficial de Docker
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg

echo \
  "deb [arch=amd64 signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | tee /etc/apt/sources.list.d/docker.list > /dev/null

# Instalar Docker
apt-get update
apt-get install -y docker-ce docker-ce-cli containerd.io

# Instalar Docker Compose
curl -L "https://github.com/docker/compose/releases/download/v2.12.2/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose

# Agregar usuario ubuntu al grupo docker
usermod -aG docker ubuntu

# Configurar Docker para iniciar con el sistema
systemctl enable docker
systemctl start docker

# Instalar y configurar UFW (firewall)
apt-get install -y ufw
ufw allow OpenSSH
ufw allow 80
ufw allow 443
ufw allow 3000
ufw --force enable

# Crear directorio para la aplicación
mkdir -p /opt/app

# Mensaje de finalización
echo "=== Instalación completada ==="
echo "Docker version: $(docker --version)"
echo "Docker Compose version: $(docker-compose --version)"


# ... (el contenido anterior se mantiene)

# AGREGAR ESTO AL FINAL del archivo existente:

# Crear docker-compose para la aplicación
cat > /opt/app/docker-compose.yml << 'EOF'
version: '3.8'

services:
  backend:
    image: ${DOCKERHUB_USERNAME:-user}/backend-oci:latest
    container_name: backend-app
    ports:
      - "3000:3000"
    environment:
      - NODE_ENV=production
    restart: unless-stopped
    healthcheck:
      test: ["CMD", "node", "-e", "require('http').get('http://localhost:3000/health', (res) => process.exit(res.statusCode === 200 ? 0 : 1))"]
      interval: 30s
      timeout: 10s
      retries: 3

  frontend:
    image: ${DOCKERHUB_USERNAME:-user}/frontend-oci:latest
    container_name: frontend-app
    ports:
      - "80:80"
    depends_on:
      - backend
    restart: unless-stopped
    healthcheck:
      test: ["CMD", "wget", "--no-verbose", "--tries=1", "--spider", "http://localhost/health"]
      interval: 30s
      timeout: 10s
      retries: 3
EOF

# Script para desplegar la aplicación
cat > /opt/app/deploy-app.sh << 'EOF'
#!/bin/bash

# Variables
DOCKERHUB_USERNAME="${1:-tuusuario}"

echo "=== Desplegando aplicación en OCI ==="

# Pull de las imágenes
docker pull $DOCKERHUB_USERNAME/backend-oci:latest
docker pull $DOCKERHUB_USERNAME/frontend-oci:latest

# Deploy con docker-compose
cd /opt/app
DOCKERHUB_USERNAME=$DOCKERHUB_USERNAME docker-compose up -d

echo "=== Aplicación desplegada ==="
echo "Frontend: http://$(curl -s ifconfig.me)"
echo "Backend: http://$(curl -s ifconfig.me):3000"
echo "Health check: http://$(curl -s ifconfig.me):3000/health"
EOF

chmod +x /opt/app/deploy-app.sh

echo "=== INSTALACIÓN COMPLETADA ==="
echo "Para desplegar la aplicación ejecuta:"
echo "  /opt/app/deploy-app.sh tuUsuarioDockerHub"
echo ""
echo "IP Pública: $(curl -s ifconfig.me)"