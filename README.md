# Práctica 3.2 - Despliegue OCI con Terraform

## 📋 Descripción
Despliegue automatizado de aplicación Frontend/Backend en Oracle Cloud Infrastructure usando Terraform y GitHub Actions.

## 🏗️ Arquitectura
- **Frontend**: Nginx + HTML/CSS/JS (Puerto 80)
- **Backend**: Node.js + Express (Puerto 3000)
- **Infraestructura**: Terraform (VCN, Security Groups, VM Ubuntu 22.04)
- **CI/CD**: GitHub Actions + Docker Hub

## 🚀 Despliegue

### Prerrequisitos
1. Cuenta OCI con API Keys configuradas
2. Repositorio GitHub con secrets configurados
3. Cuenta Docker Hub

### Secrets de GitHub Requeridos
- `OCI_TENANCY_OCID`
- `OCI_USER_OCID`
- `OCI_FINGERPRINT`
- `OCI_REGION`
- `OCI_COMPARTMENT_ID`
- `OCI_PRIVATE_KEY`
- `DOCKERHUB_USERNAME`
- `DOCKERHUB_TOKEN`
- `EMAIL_USER`
- `EMAIL_PASS`
- `NOTIFICATION_EMAIL`

### Flujo de Despliegue
1. **Push a main/master** → Trigger GitHub Actions
2. **Build** → Construye y sube imágenes Docker
3. **Infrastructure** → Terraform aplica configuración OCI
4. **Deploy** → Instancia ejecuta script de instalación
5. **Notification** → Email con IP pública

## 📊 Endpoints
- **Frontend**: http://[IP_PUBLICA]
- **Backend API**: http://[IP_PUBLICA]:3000
- **Health Check**: http://[IP_PUBLICA]:3000/health

## 🛠️ Comandos Útiles

```bash
# SSH a la instancia
ssh -i clave_privada.pem ubuntu@[IP_PUBLICA]

# Ver contenedores
docker ps

# Ver logs
docker logs backend-app
docker logs frontend-app

# Redeploy
/opt/app/deploy-app.sh [DOCKERHUB_USERNAME]