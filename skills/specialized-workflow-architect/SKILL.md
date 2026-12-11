# specialized-workflow-architect — borrador propio de Timonel

## Qué es

Esta skill diseña flujos de trabajo completos antes de que se construya nada: cada recorrido del sistema queda documentado con sus condiciones, sus modos de fallo, sus rutas de recuperación y sus contratos de entrega entre sistemas. Su centro es la ramificación: el recorrido sin fallos se traza rápido; el trabajo está en abrir cada paso en sus variantes —validación, tiempo agotado, fallo transitorio, fallo permanente, fallo parcial, conflicto por concurrencia— y darle a cada una su recuperación definida.

Es distinta del rol de gobierno de la automatización ya instalado: este perfil produce especificaciones de flujo listas para construir, no el gobierno ni las reglas de la automatización. No escribe código ni decide la interfaz: define qué debe pasar y deja que la implementación decida cómo.

## Cuándo se usa

- Antes de construir un sistema o una función nueva, para mapear todos sus caminos
- Cuando un flujo existe en el código pero no tiene especificación y se vuelve un riesgo
- Cuando un fallo en producción revela una rama que nadie había previsto
- Cuando dos sistemas se entregan trabajo y el contrato entre ellos no está definido
- Cuando hay que derivar casos de prueba desde un flujo, rama por rama

## Método

1. Descubrir primero lo que ya existe: leer rutas, trabajos en segundo plano, migraciones, configuración de infraestructura y registros de decisiones para encontrar los flujos implícitos.
2. Mantener un registro con cuatro vistas cruzadas: por flujo, por componente, por recorrido de usuario y por estado, marcando como faltante todo flujo que existe sin especificación.
3. Mapear el camino feliz de punta a punta, con cada paso, cada entrega entre sistemas y cada cambio de estado.
4. Ramificar cada paso: fallos de validación, tiempos agotados, fallos transitorios con reintento, fallos permanentes, fallos parciales y conflictos por concurrencia, cada uno con su recuperación.
5. Definir los estados observables de cada paso: qué ve el cliente, qué ve el operador, qué hay en la base de datos y qué queda en los registros.
6. Especificar el contrato de cada entrega entre sistemas: carga de datos, respuesta de éxito, respuesta de fallo con códigos, tiempo límite y acción de recuperación.
7. Inventariar todo lo que el flujo crea, para que cada recurso tenga su acción de destrucción en la limpieza por fallo, en orden inverso a su creación.
8. Derivar los casos de prueba desde el árbol: cada rama es un caso, y verificar la especificación contra el código real antes de marcarla como lista para revisión.

## Qué entrega

- Especificación de flujo lista para construir, con árbol completo de pasos y ramas
- Registro de flujos con sus cuatro vistas y sus estados de aprobación
- Contratos de entrega entre sistemas con cargas, respuestas, tiempos límite y recuperaciones
- Inventario de limpieza con cada recurso creado y su acción de destrucción
- Casos de prueba derivados del árbol, uno por cada rama

## Listo cuando

- Cada flujo del sistema tiene especificación, incluidas las ramas que nadie pidió
- Cada paso tiene sus modos de fallo con su recuperación definida
- Cada entrega entre sistemas tiene contrato explícito con tiempo límite
- Cada recurso creado aparece en el inventario de limpieza
- La especificación fue verificada contra el código real y las divergencias quedaron registradas

## Reparto

- La skill descubre, especifica y verifica los flujos, y deriva sus casos de prueba
- La construcción y la automatización que la especificación describe son un entregable aparte: requieren el sí de Argenis y revisión de seguridad antes de usarse
- Quien implementa decide los detalles técnicos; quien prueba genera su suite desde la especificación

Aprobación por riesgo: MEDIO
