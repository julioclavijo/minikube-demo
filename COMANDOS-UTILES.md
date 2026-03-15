# Comandos Útiles para Demo Minikube

## Comandos Básicos

### Iniciar el Demo
```bash
./demo.sh
```

### Verificar instalación
```bash
./test-minikube.sh
```

### Limpiar todo
```bash
# Eliminar namespace del demo
minikube kubectl -- delete namespace demo

# Detener Minikube
minikube stop

# Eliminar completamente el clúster (opcional)
minikube delete --all
```

## Comandos con Alias

### Crear alias temporal
```bash
alias kubectl='minikube kubectl --'
```

### Comandos comunes con alias
```bash
# Ver todos los recursos
kubectl get all -n demo

# Ver pods específicos
kubectl get pods -n demo

# Ver logs de un pod
kubectl logs -n demo <nombre-del-pod>

# Ver detalles de un recurso
kubectl describe deployment -n demo webapp
kubectl describe service -n demo webapp
kubectl describe ingress -n demo webapp

# Eliminar recursos
kubectl delete -f minikube-demo/
```

## Comandos de Minikube

### Estado del clúster
```bash
minikube status
minikube ip
minikube dashboard
```

### Addons
```bash
minikube addons list
minikube addons enable ingress
minikube addons disable ingress
```

### Configuración
```bash
minikube config view
minikube config set memory 4096
minikube config set cpus 2
```

## Comandos de Docker

### Verificar Docker
```bash
docker --version
docker ps
systemctl status docker
```

### Iniciar/Detener Docker
```bash
sudo systemctl start docker
sudo systemctl stop docker
sudo systemctl restart docker
```

## Comandos de Verificación

### Verificar acceso a la aplicación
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

### Verificar recursos Kubernetes
```bash
# Ver todos los namespaces
minikube kubectl -- get namespaces

# Ver recursos en namespace demo
minikube kubectl -- get all -n demo

# Ver eventos
minikube kubectl -- get events -n demo

# Ver configuración
minikube kubectl -- config view
```

## Solución de Problemas

### Si Minikube no inicia
```bash
# Ver logs de Minikube
minikube logs

# Reiniciar Minikube
minikube stop
minikube delete
minikube start --memory=2048 --cpus=2 --driver=docker
```

### Si los pods no se crean
```bash
# Ver descripción del deployment
minikube kubectl -- describe deployment -n demo webapp

# Ver eventos del namespace
minikube kubectl -- get events -n demo --sort-by='.lastTimestamp'
```

### Si el ingress no funciona
```bash
# Verificar addon ingress
minikube addons list | grep ingress

# Habilitar ingress si no está
minikube addons enable ingress

# Ver detalles del ingress
minikube kubectl -- describe ingress -n demo webapp
```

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