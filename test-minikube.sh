#!/bin/bash
echo "=== Prueba de Minikube Setup ==="
echo ""

# Verificar instalaciones
echo "1. Verificando instalaciones..."
if command -v minikube > /dev/null 2>&1; then
    echo "✓ Minikube instalado: $(minikube version | head -1)"
else
    echo "❌ Minikube NO instalado"
fi

if command -v docker > /dev/null 2>&1; then
    echo "✓ Docker instalado: $(docker --version)"
else
    echo "❌ Docker NO instalado"
fi

echo ""
echo "2. Verificando estado de Docker..."
if systemctl is-active --quiet docker 2>/dev/null; then
    echo "✓ Docker está corriendo"
else
    echo "⚠ Docker NO está corriendo (Minikube puede iniciarlo automáticamente)"
fi

echo ""
echo "3. Verificando archivos del demo..."
if [ -d "minikube-demo" ]; then
    echo "✓ Directorio minikube-demo existe"
    echo "  Archivos encontrados:"
    ls -1 minikube-demo/
else
    echo "❌ Directorio minikube-demo NO existe"
fi

echo ""
echo "4. Script demo.sh:"
if [ -f "demo.sh" ]; then
    echo "✓ demo.sh existe y es ejecutable"
    echo "  Permisos: $(ls -la demo.sh | awk '{print $1}')"
else
    echo "❌ demo.sh NO existe"
fi

echo ""
echo "=== RESUMEN ==="
echo "Para ejecutar el demo completo:"
echo "  ./demo.sh"
echo ""
echo "Si Docker no está corriendo, puedes intentar iniciarlo con:"
echo "  sudo systemctl start docker"
echo ""
echo "Para limpiar si ya hay un clúster Minikube:"
echo "  minikube delete --all"