# AGENTS.md - Comandos para opencode

Este archivo registra los comandos de lint, typecheck y verificación que opencode debe ejecutar al completar tareas.

## Comandos de Verificación

### Validación de YAML
```bash
# Validar todos los archivos YAML en minikube-demo/
yamllint minikube-demo/*.yaml
```

### Verificación de scripts Bash
```bash
# Verificar sintaxis de scripts (si shellcheck está instalado)
if command -v shellcheck > /dev/null 2>&1; then
    shellcheck demo.sh test-minikube.sh
else
    echo "⚠ shellcheck no está instalado. Instalar con: sudo apt-get install shellcheck"
    # Verificación básica de sintaxis
    bash -n demo.sh
    bash -n test-minikube.sh
fi
```

### Validación de Kubernetes
```bash
# Validar archivos YAML con kubectl (dry-run)
for file in minikube-demo/*.yaml; do
    minikube kubectl -- apply -f "$file" --dry-run=client
done
```

## Comandos de Ejecución

### Ejecutar demo completa
```bash
./demo.sh
```

### Probar entorno
```bash
./test-minikube.sh
```

## Comandos de Limpieza

### Limpiar demo
```bash
minikube kubectl -- delete -f minikube-demo/
```

### Limpiar Minikube
```bash
minikube stop
# Opcional: minikube delete --all
```

## Agregar Nuevos Comandos

Para agregar nuevos comandos de verificación:
1. Identificar la herramienta necesaria (ej: linter para un lenguaje específico)
2. Agregar el comando correspondiente en esta sección
3. Especificar si es obligatorio u opcional

Ejemplo para proyectos Python:
```bash
# Si existe requirements.txt o setup.py
pip install -r requirements.txt
python -m pytest tests/
```

Ejemplo para proyectos Node.js:
```bash
# Si existe package.json
npm run lint
npm run typecheck
npm test
```

## Notas

- opencode ejecutará estos comandos después de completar tareas importantes
- Los errores en los comandos de lint/typecheck deben ser corregidos antes de considerar la tarea completada
- Actualizar este archivo cuando se añadan nuevas herramientas al proyecto