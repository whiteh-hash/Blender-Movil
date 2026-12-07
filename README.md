# Blender Móvil

Proyecto para adaptar el núcleo original de Blender a Android, con una interfaz táctil inspirada en el mockup aprobado.

## Objetivo

Construir una aplicación Android que reutilice el motor y las capacidades reales de Blender siempre que sea técnicamente viable. No se plantea reescribir Blender desde cero ni presentar una interfaz simulada como si fuera el motor 3D.

## Principios del proyecto

- **Motor original:** investigar y portar componentes oficiales de Blender; documentar cualquier adaptación o limitación.
- **Android primero:** interfaz táctil, ciclo de vida Android, almacenamiento y permisos compatibles con Android moderno.
- **Diseño de referencia:** la aplicación debe reproducir la estructura visual del mockup acordado: tema oscuro, barra superior, espacios de trabajo, viewport 3D central, herramientas laterales, Outliner, propiedades y timeline.
- **Transparencia:** separar claramente funciones implementadas, prototipos visuales y funciones pendientes.
- **Hardware modesto:** priorizar un perfil de recursos bajos para dispositivos con memoria limitada. El Redmi A5 (3 GB RAM) es el primer dispositivo objetivo de pruebas; no se promete renderizado pesado ni paridad completa con escritorio en ese hardware.

## Fases previstas

1. **Auditoría técnica:** versión de Blender de partida, dependencias, toolchain Android/NDK, backend gráfico y restricciones de licencia.
2. **Prueba de viabilidad:** compilar una porción mínima del motor para Android y ejecutar una prueba real en dispositivo.
3. **Capa Android:** integración nativa mediante JNI/NDK y ciclo de vida de la aplicación.
4. **Interfaz táctil:** implementar el diseño de referencia y conectar controles a operaciones reales del motor.
5. **Funciones 3D incrementales:** navegación, selección, edición básica de malla, materiales y exportación.
6. **CI y distribución:** compilaciones reproducibles, pruebas y APKs de desarrollo.

## Estado inicial

Repositorio creado. La auditoría técnica y la primera prueba de compilación aún no se han realizado. No existe todavía un APK funcional.

## Estructura prevista

- `docs/`: arquitectura, decisiones técnicas y especificación de interfaz.
- `android/`: aplicación Android y capa de integración.
- `engine/`: scripts y adaptaciones de compilación del motor.
- `.github/workflows/`: automatización de CI.

La estructura se ampliará después de validar la estrategia de compilación, evitando crear módulos ficticios o código que no pueda compilarse.
