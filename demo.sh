#!/bin/bash
echo "=== Demo Minikube Básico ==="
echo ""

# Verificar que Minikube esté instalado
if ! command -v minikube > /dev/null 2>&1; then
    echo "❌ Minikube no está instalado."
    echo "Por favor instala Minikube primero."
    exit 1
fi

# Verificar que Docker esté instalado (no necesariamente corriendo)
if ! command -v docker > /dev/null 2>&1; then
    echo "❌ Docker no está instalado."
    echo "Por favor instala Docker primero."
    exit 1
fi

echo "✓ Minikube y Docker verificados"

alias kubectl='minikube kubectl --'
echo "✓ Alias creado: kubectl='minikube kubectl --'"

echo "1. Iniciando Minikube..."
minikube start --memory=2048 --cpus=2 --driver=docker
minikube addons enable ingress

echo ""
echo "2. Desplegando aplicación..."
kubectl apply -f minikube-demo/
kubectl wait --for=condition=Ready pod -n demo --all --timeout=60s

echo ""
echo "3. Mostrando estado..."
echo "=== Namespaces ==="
kubectl get namespaces
echo ""
echo "=== Recursos en namespace 'demo' ==="
kubectl get all -n demo

echo ""
echo "4. Configurando acceso..."
MINIKUBE_IP=$(minikube ip)
echo "Minikube IP: $MINIKUBE_IP"
echo ""
echo "Agregar a /etc/hosts:"
echo "sudo sh -c 'echo \"$MINIKUBE_IP demo.local\" >> /etc/hosts'"

echo ""
echo "5. Probar la aplicación:"
echo "curl http://demo.local"
echo ""
echo "=== ALIAS PERMANENTE (opcional) ==="
echo "Para hacer el alias permanente, agregar a ~/.zshrc:"
echo "echo \"alias kubectl='minikube kubectl --'\" >> ~/.zshrc"
echo "source ~/.zshrc"
echo ""
echo "6. Para limpiar:"
echo "kubectl delete namespace demo"
echo "minikube stop"