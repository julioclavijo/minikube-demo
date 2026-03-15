# Demo Minikube Básico

## Objetivo
Demostrar el uso básico de Minikube para desplegar una aplicación web simple.

## Requisitos
- Minikube v1.38+
- Docker instalado y funcionando
- 2GB RAM disponible
- Acceso a internet para descargar imágenes

## Uso Rápido

### Opción 1: Usar script automatizado
```bash
chmod +x ../demo.sh
../demo.sh
```

### Opción 2: Pasos manuales
1. Iniciar Minikube:
   ```bash
   minikube start --memory=2048 --cpus=2 --driver=docker
   minikube addons enable ingress
   ```

2. Desplegar aplicación:
   ```bash
   minikube kubectl -- apply -f .
   ```

3. Verificar estado:
   ```bash
   minikube kubectl -- get all -n demo
   ```

4. Configurar acceso:
   ```bash
   echo "$(minikube ip) demo.local" | sudo tee -a /etc/hosts
   ```

5. Probar:
   ```bash
   curl http://demo.local
   ```

## Estructura de Archivos
- `01-namespace.yaml`: Crea namespace 'demo'
- `02-deployment.yaml`: 2 pods de nginx (replicas)
- `03-service.yaml`: Service tipo ClusterIP
- `04-ingress.yaml`: Ingress para demo.local

## Configuración de Alias

### Alias Temporal (para la sesión actual)
```bash
alias kubectl='minikube kubectl --'
```

### Alias Permanente (Zsh)
```bash
echo "alias kubectl='minikube kubectl --'" >> ~/.zshrc
source ~/.zshrc
```

### Alias Permanente (Bash)
```bash
echo "alias kubectl='minikube kubectl --'" >> ~/.bashrc
source ~/.bashrc
```

## Comandos Útiles

### Comandos Básicos
```bash
# Ver todos los recursos
kubectl get all -n demo

# Ver logs de pods
kubectl logs -n demo -l app=webapp

# Ver detalles del ingress
kubectl describe ingress -n demo webapp

# Escalar deployment
kubectl scale deployment -n demo webapp --replicas=3
```

### Comandos de Verificación
```bash
# Obtener IP de Minikube
MINIKUBE_IP=$(minikube ip)
echo "IP: $MINIKUBE_IP"

# Agregar a /etc/hosts
echo "$MINIKUBE_IP demo.local" | sudo tee -a /etc/hosts

# Probar acceso
curl http://demo.local
curl -I http://demo.local
```

### Comandos de Minikube
```bash
minikube status
minikube ip
minikube dashboard
minikube addons list
minikube addons enable ingress
```

### Comandos de Docker
```bash
docker --version
docker ps
systemctl status docker
sudo systemctl start docker
sudo systemctl stop docker
sudo systemctl restart docker
```

## Limpieza
```bash
# Eliminar todos los recursos del demo
kubectl delete namespace demo

# Detener Minikube
minikube stop

# Eliminar completamente el clúster (opcional)
minikube delete
```

## Output Esperado
- 2 pods en estado "Running" en namespace 'demo'
- Service tipo ClusterIP con puerto 80
- Ingress configurado para demo.local
- Acceso vía `curl http://demo.local` muestra página default de nginx

## Solución de Problemas

### Docker no está corriendo
```bash
sudo systemctl start docker
sudo systemctl enable docker
```

### Error de memoria insuficiente
Modificar el script `demo.sh` línea 9:
```bash
minikube start --memory=1024 --cpus=1 --driver=docker
```

### Ingress no funciona
```bash
minikube addons list | grep ingress
minikube addons enable ingress
```

### /etc/hosts sin permisos
```bash
sudo nano /etc/hosts
# Agregar: <minikube-ip> demo.local
```

## Notas
- Minikube incluye su propio kubectl: `minikube kubectl --`
- El alias simplifica los comandos
- El demo es completamente autónomo y fácil de limpiar
- Ideal para pruebas y aprendizaje de Kubernetes básico

## Comandos Avanzados (Opcionales)

### Escalar la aplicación
```bash
# Escalar a 3 replicas
minikube kubectl -- scale deployment -n demo webapp --replicas=3

# Ver pods escalados
minikube kubectl -- get pods -n demo
```

### Actualizar la imagen
```bash
# Actualizar a nueva versión
minikube kubectl -- set image deployment -n demo webapp nginx=nginx:latest

# Ver rollout status
minikube kubectl -- rollout status deployment -n demo webapp
```

### Port-forward para acceso directo
```bash
# Acceder directamente a un pod
minikube kubectl -- port-forward -n demo deployment/webapp 8080:80

# En otro terminal
curl http://localhost:8080
```

## Limpieza Completa
```bash
# 1. Eliminar recursos del demo
minikube kubectl -- delete -f minikube-demo/

# 2. Verificar que no queden recursos
minikube kubectl -- get all --all-namespaces

# 3. Detener Minikube
minikube stop

# 4. Eliminar clúster (opcional)
minikube delete --all

# 5. Verificar estado final
minikube status
```