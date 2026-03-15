# Ejemplo de uso de opencode con Minikube

Este repositorio contiene un ejemplo práctico de cómo utilizar minnukube para automatizar tareas de infraestructura y despliegue con Kubernetes.

## Estructura del proyecto

```
.
├── COMANDOS-UTILES.md     # Resumen completo de comandos para la demo
├── docs/demo.md           # Documentación detallada de la demo
├── demo.sh                # Script automatizado para ejecutar la demo
├── test-minikube.sh       # Script de verificación del entorno
├── minikube-demo/         # Archivos YAML de Kubernetes
│   ├── 01-namespace.yaml
│   ├── 02-deployment.yaml
│   ├── 03-service.yaml
│   ├── 04-ingress.yaml
│   └── README.md
└── .continue/             # Configuración de opencode
```

## Objetivo

Demostrar cómo opencode puede ayudar con:
- Automatización de despliegues en Kubernetes
- Gestión de infraestructura local con Minikube
- Documentación de proyectos técnicos
- Resolución de problemas comunes

## Demo incluida

El repositorio incluye una demo básica de Minikube que despliega:
- Namespace `demo`
- Deployment con 2 réplicas de nginx:alpine
- Service tipo ClusterIP
- Ingress para acceso vía `demo.local`

### Comandos rápidos

```bash
# Ejecutar demo completa
./demo.sh

# Verificar entorno
./test-minikube.sh

# Ver comandos útiles
cat COMANDOS-UTILES.md
```

### Documentación detallada

Consulta [docs/demo.md](docs/demo.md) para:
- Requisitos del sistema
- Pasos de instalación manual
- Solución de problemas
- Comandos avanzados

## Uso con opencode

Este proyecto sirve como ejemplo de cómo opencode puede:
- Revisar y mejorar documentación
- Automatizar despliegues
- Resolver problemas de configuración
- Mantener consistencia en proyectos técnicos

## Licencia

Este proyecto es de código abierto para fines educativos y demostrativos.