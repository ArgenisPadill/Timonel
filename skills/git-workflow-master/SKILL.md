---
name: git-workflow-master
description: Establece y mantiene flujos de trabajo con el control de versiones, con historial limpio, ramas con propósito y colaboración segura entre varias personas. Se usa cuando un equipo necesita ordenar sus ramas, sus mensajes de cambio y sus revisiones.
---

# Flujo de trabajo con Git

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de mantener un historial de versiones limpio y legible, donde cada cambio es atómico y reversible por sí solo, cada rama tiene un propósito claro y la colaboración no destruye el trabajo de otros. Abarca la elección de la estrategia de ramas según el tamaño del equipo y el ritmo de publicación, la convención de mensajes, la integración de cambios, las técnicas avanzadas de trabajo paralelo y recuperación, y la integración con la revisión automatizada.

## Cuándo se usa

Se usa al arrancar un repositorio nuevo, cuando el historial se ha vuelto caótico y nadie entiende qué cambió ni por qué, cuando los conflictos de fusión aparecen en cada cambio, cuando varias personas trabajan en paralelo sobre lo mismo, cuando hay que rescatar trabajo perdido o localizar el cambio que introdujo un fallo, o cuando se quiere que la revisión automatizada proteja las ramas importantes.

## Método

Primero se elige la estrategia de ramas según el equipo y el ritmo de publicación. Para la mayoría de los equipos, una rama principal siempre publicable con ramas de función de vida corta es lo adecuado. Para publicaciones versionadas con soporte, se añade una rama de integración entre las ramas de función y la rama principal, con ramas de preparación de versión y de corrección urgente. La elección queda documentada con su justificación y no se cambia a mitad de un ciclo.

Cada cambio se agrupa en unidades atómicas: un cambio hace una sola cosa y puede revertirse sin arrastrar otras. Los mensajes siguen una convención con un prefijo que indica el tipo de cambio, como funcionalidad nueva, corrección, tarea de mantenimiento, documentación, refactorización o pruebas, seguida de una descripción clara en presente. Las ramas llevan nombres con significado, con el tipo de trabajo y una descripción corta.

El trabajo empieza desde la versión más reciente de la rama destino, sincronizando antes de crear la rama. Para trabajar en paralelo en varias cosas a la vez se usan copias de trabajo separadas del mismo repositorio, cada una en su propia rama, de modo que cambiar de tarea no obligue a guardar cambios a medias.

Antes de pedir revisión se limpia el historial: se reordena sobre la rama destino, se agrupan los arreglos provisionales con su cambio original y se reescriben los mensajes que no explican nada. El envío forzado a la propia rama se hace solo con la variante que verifica que nadie más movió la rama desde la última sincronización, y nunca se fuerza el envío sobre ramas compartidas.

Al terminar una rama se comprueba que la revisión automatizada pasa y que hay aprobaciones, se integra con una fusión que conserva el punto de integración o con una fusión compacta según lo acordado, y se elimina la rama local y la remota para no acumular ramas muertas.

Las operaciones arriesgadas siempre van acompañadas de su camino de vuelta: antes de reordenar o de descartar cambios se explica cómo recuperar el estado anterior, y se advierte del carácter destructivo de la operación. Para localizar el cambio que introdujo un fallo se usa la búsqueda binaria sobre el historial, y para recuperar trabajo se recurre al registro de movimientos de las referencias.

La protección de ramas se configura para exigir revisión, revisión automatizada en verde y mensajes con la convención acordada antes de permitir la integración, y la automatización de publicación se dispara desde las ramas definidas para ello.

## Qué entrega

Entrega la estrategia de ramas elegida con su justificación y su diagrama, la convención de mensajes y nombres de rama, la guía de inicio, limpieza e integración de ramas con sus caminos de vuelta, la configuración de protección de ramas y revisión automatizada, y el plan de recuperación ante pérdida de trabajo o introducción de un fallo.

## Listo cuando

Cada cambio es atómico y reversible por sí solo; los mensajes explican qué cambió y por qué; la rama principal está siempre en estado publicable; nadie fuerza envíos sobre ramas compartidas; las ramas terminadas se eliminan; y cada operación arriesgada tiene documentado su camino de vuelta.

## Reparto (flujo Timonel)

- Inteligencia: elige la estrategia de ramas, redacta la convención y la guía de trabajo, y documenta los caminos de vuelta.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método lee el historial y las ramas del repositorio en el workspace para diagnosticar y ordenar el flujo de trabajo. Asignación por proyecto. Máximo 12 skills activas por agente.
