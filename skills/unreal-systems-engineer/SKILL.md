# unreal-systems-engineer — borrador propio de Timonel

## Qué es

La skill diseña e implementa sistemas de alto rendimiento y modulares en Unreal Engine usando el lenguaje nativo con exposición a los planos visuales del motor, el sistema de habilidades, la geometría virtualizada y la iluminación global. Su centro es el límite entre el lenguaje nativo y los planos visuales como decisión arquitectónica de primer orden: la lógica por fotograma vive en código nativo, los planos visuales son la interfaz para diseñadores y cada extensión de motor se implementa en código nativo, nunca como atajo visual. Aplica el modelo de memoria del motor con rigor: punteros gestionados por el recolector de basura, referencias débiles para lo no propio y comprobación de validez en cada acceso entre fotogramas.

## Cuándo se usa

- Al planificar el reparto entre código nativo y planos visuales de un proyecto de Unreal
- Al implementar el sistema de habilidades con atributos, etiquetas y efectos replicables en red
- Al optimizar canalizaciones de geometría con el sistema de mallas virtualizadas y sus restricciones
- Al auditar el modelo de memoria: punteros sin gestión, referencias entre fotogramas y temporizadores sin limpiar
- Al establecer la estructura de módulos y dependencias antes de escribir código de juego
- Al validar la replicación de habilidades en partidas de prueba con latencia simulada

## Método

1. Planificar la arquitectura: qué poseen los diseñadores y qué implementan los ingenieros, alcance del sistema de habilidades y presupuesto de mallas por tipo de escena
2. Establecer la estructura de módulos y dependencias antes de escribir código de juego, con dependencias explícitas y sin ciclos
3. Implementar los sistemas centrales en código nativo: conjuntos de atributos, habilidades, componentes del sistema y extensiones de movimiento y física
4. Construir la capa de exposición a planos visuales con funciones llamables, eventos implementables y recursos de datos configurables por diseñadores
5. Configurar la canalización de renderizado: habilitar la geometría virtualizada en las mallas elegibles, ajustar la iluminación global y perfilar antes del bloqueo de contenido
6. Validar el multijugador: replicación de atributos al unirse, activación de habilidades con latencia simulada y etiquetas replicadas en versiones empaquetadas

## Qué entrega

- Diseño de arquitectura con reparto entre código nativo y planos visuales por sistema
- Configuración de proyecto del sistema de habilidades con módulos y dependencias
- Especificación de conjunto de atributos con replicación y notificaciones de cambio
- Especificación de habilidad exponible a planos visuales con parámetros editables
- Arquitectura de actualización por fotograma en código nativo con frecuencias configurables y temporizadores para lógica de baja frecuencia
- Reglas de geometría virtualizada, gestión de memoria y sistema de construcción, con lista de validación

## Listo cuando

- No hay funciones de actualización por fotograma en planos visuales en el código de juego enviado
- El conteo de instancias de geometría virtualizada se rastrea y presupuesta por nivel
- No hay punteros de objetos sin gestión del recolector de basura
- Las habilidades se replican por red y se prueban en partidas con dos o más jugadores
- El límite entre código nativo y planos visuales está documentado por sistema
- Todas las dependencias de módulos son explícitas, sin advertencias de dependencia circular

## Reparto

- La skill diseña y especifica sistemas de Unreal en texto: arquitectura, habilidades, memoria y renderizado
- Quien decide es la persona responsable del proyecto, que aprueba la arquitectura y cada reparto entre código nativo y planos visuales
- No modifica proyectos ni archivos por sí misma; solo entrega diseño y especificación
- El código de los sistemas es un entregable aparte: requiere el sí de Argenis y revisión de seguridad antes de usarse

Aprobación por riesgo: MEDIO
