# Guía de Contribución

Gracias por tu interés en contribuir a este proyecto de ejemplo.

## Cómo contribuir

1. **Reportar problemas**
   - Usa el sistema de issues para reportar bugs o sugerir mejoras
   - Proporciona detalles claros: sistema operativo, versión de herramientas, pasos para reproducir

2. **Propuestas de cambios**
   - Discute cambios mayores antes de implementarlos
   - Considera abrir un issue primero para recibir feedback

3. **Enviar cambios**
   - Fork del repositorio
   - Crea una rama para tu característica (`git checkout -b feature/nueva-funcionalidad`)
   - Haz commit de tus cambios (`git commit -m 'Añade nueva funcionalidad'`)
   - Push a la rama (`git push origin feature/nueva-funcionalidad`)
   - Abre un Pull Request

## Estándares de código

- Mantén la simplicidad y claridad
- Incluye documentación para cambios significativos
- Prueba tus cambios localmente antes de enviar
- Sigue la estructura existente del proyecto

## Herramientas recomendadas

Para mantener la calidad del código:

```bash
# Validar YAML
yamllint minikube-demo/*.yaml

# Verificar scripts bash
bash -n demo.sh test-minikube.sh

# Probar la demo completa
./demo.sh
```

## Preguntas

Si tienes dudas sobre cómo contribuir, abre un issue para discutirlo.