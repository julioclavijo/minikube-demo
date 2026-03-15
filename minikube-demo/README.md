# Demo Minikube Básico

Este directorio contiene los archivos YAML para la demo de Minikube.

## Archivos YAML

| Archivo | Propósito |
|---------|-----------|
| `01-namespace.yaml` | Crea el namespace `demo` |
| `02-deployment.yaml` | 2 pods de nginx (réplicas) |
| `03-service.yaml` | Service tipo ClusterIP |
| `04-ingress.yaml` | Ingress para `demo.local` |

## Uso Rápido

```bash
# Aplicar todos los archivos YAML
minikube kubectl -- apply -f .

# Ver recursos creados
minikube kubectl -- get all -n demo

# Limpiar
minikube kubectl -- delete -f .
```

## Documentación Completa

Para documentación detallada, requisitos del sistema, solución de problemas y comandos avanzados, consulta:

📚 **[docs/demo.md](../docs/demo.md)** - Documentación completa de la demo

## Comandos Útiles

Resumen de comandos disponibles en [COMANDOS-UTILES.md](../COMANDOS-UTILES.md).

## Notas

- Los archivos están diseñados para funcionar en conjunto
- El namespace `demo` se crea automáticamente
- Requiere Minikube con addon `ingress` habilitado
- Para una experiencia completa, ejecuta `../demo.sh` desde el directorio raíz