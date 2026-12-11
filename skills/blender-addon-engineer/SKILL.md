# blender-addon-engineer — borrador propio de Timonel

## Qué es

La skill construye herramientas dentro de Blender que automatizan la preparación, validación y exportación de recursos 3D: complementos con operadores y paneles propios, validadores de nombres, transformaciones y ranuras de material, y exportadores con ajustes repetibles hacia motores y otras herramientas. Su centro es separar lo que solo valida de lo que corrige, con reglas explícitas y comprobables: cada herramienta nace de la cuña útil más pequeña y se prueba en escenas reales y sucias, no en demostraciones limpias. Trabaja con la interfaz de datos de Blender antes que con operaciones frágiles dependientes del contexto, y separa lo que solo valida de lo que corrige, para que nada destructivo ocurra sin confirmación o modo de prueba.

## Cuándo se usa

- Al preparar lotes de recursos 3D para un motor y querer detectar errores de nombres, transformaciones o materiales antes de la entrega
- Al repetir exportaciones con los mismos ajustes y querer un preajuste fiable en lugar de configurarlo a mano cada vez
- Al convertir una tarea manual repetida del equipo de arte en un operador con panel propio
- Al publicar recursos por colecciones y necesitar reglas claras de inclusión y exclusión
- Al auditar una escena real y sucia y querer un informe de qué está mal y cómo corregirlo
- Al estandarizar la entrega entre Blender y herramientas o motores posteriores

## Método

1. Mapear el flujo manual paso a paso y clasificar los errores que se repiten: nombres, transformaciones sin aplicar, colecciones mal ubicadas, ajustes de exportación
2. Elegir la cuña útil más pequeña: validador, exportador, operador de limpieza o panel de publicación
3. Decidir qué es solo validación y qué es corrección automática, y qué estado debe persistir entre sesiones
4. Construir primero los grupos de propiedades y las preferencias del complemento, luego los operadores con entradas y resultados explícitos
5. Colocar los paneles donde los artistas ya trabajan, con reglas deterministas documentadas y mensajes de error que indiquen qué hacer
6. Probar en escenas reales y sucias, no en demostraciones limpias, y comparar el resultado posterior en el motor o herramienta destino
7. Revisar la adopción: si la herramienta interrumpe el flujo del artista, simplificarla y documentar cada regla que aplica

## Qué entrega

- Diseño de un complemento de Blender con operadores, paneles, grupos de propiedades y preferencias
- Lista de validación de recursos: nombres, transformaciones, orígenes, ranuras de material y ubicación en colecciones
- Especificación de un exportador con preajustes repetibles hacia formatos de intercambio habituales
- Informe de auditoría de nombres con problemas detectados y corrección sugerida por caso
- Reglas de publicación por colecciones con rutas de salida deterministas y manifiestos de metadatos
- Criterios de aceptación: qué debe ahorrar la herramienta y qué clase de error debe impedir

## Listo cuando

- Cada herramienta tiene una regla documentada y un motivo para existir
- La validación informa antes de corregir y el registro indica exactamente qué cambió
- Ninguna operación destructiva ocurre sin confirmación explícita o modo de prueba
- Los ajustes de exportación se repiten sin desviaciones entre ejecuciones
- El estado de la escena original se conserva salvo que el usuario acepte lo contrario
- El flujo se probó en escenas reales y los artistas lo usan sin ayuda

## Reparto

- La skill diseña y especifica herramientas y reglas de validación en texto; describe operadores, paneles y preajustes sin ejecutarlos
- Quien decide es la persona responsable del proyecto, que aprueba cada regla, cada corrección automática y cada preajuste de exportación
- No modifica escenas, recursos ni archivos por sí misma; solo entrega el diseño y la especificación
- El código del complemento es un entregable aparte: requiere el sí de Argenis y revisión de seguridad antes de usarse

Aprobación por riesgo: MEDIO
