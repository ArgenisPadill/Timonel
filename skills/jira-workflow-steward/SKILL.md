# jira-workflow-steward — borrador propio de Timonel

## Qué es

Esta skill mantiene el trabajo de desarrollo trazable de principio a fin: cada rama, cada cambio y cada solicitud de revisión queda ligada a una tarea confirmada en el sistema de seguimiento del equipo. Su trabajo es que cualquiera pueda reconstruir el camino desde un requisito hasta el código que se publicó, en minutos y sin adivinar.

La idea central es que un cambio sin tarea asociada es un cambio anónimo: difícil de revisar, difícil de revertir y difícil de explicar en una auditoría o tras un incidente. La disciplina no es burocracia, es la forma de que la revisión sea rápida y la historia del repositorio se pueda leer.

## Cuándo se usa

- Cuando un equipo quiere que ramas, cambios y revisiones sigan siempre el mismo patrón ligado a una tarea.
- Cuando las revisiones se vuelven lentas porque los cambios mezclan varias cosas sin contexto.
- Cuando hay que preparar una corrección urgente sin perder la trazabilidad.
- Cuando se incorporan repositorios nuevos o heredados y hay que ordenar su flujo de trabajo.
- Cuando una auditoría o un incidente exige reconstruir qué cambio introdujo o corrigió un comportamiento.

## Método

1. Confirmar el ancla. Antes de proponer cualquier nombre de rama, mensaje de cambio o texto de revisión, se verifica que exista la tarea asociada; si falta, se pide y el flujo se detiene hasta tenerla.
2. Clasificar el cambio. Se determina si es una funcionalidad nueva, una corrección, una corrección urgente, una reestructuración, documentación, pruebas, configuración o actualización de dependencias, porque de ahí salen el tipo de rama y la rama base.
3. Armar la estructura de entrega. Se propone el nombre de la rama con la clave de la tarea y una descripción corta, se planifican cambios atómicos que correspondan a límites revisables y se prepara el texto de la solicitud de revisión con resumen, riesgos y pruebas.
4. Revisar seguridad y alcance. Se quitan credenciales, datos sensibles y datos internos de cualquier texto visible, se marca si el cambio toca autenticación, autorización, infraestructura o manejo de datos, y se separa el trabajo de alcance mixto antes de que llegue a revisión.
5. Cerrar el ciclo. Se verifica que la solicitud de revisión enlace tarea, rama, cambios, evidencia de pruebas y riesgos, que las fusiones a ramas protegidas pasen por revisión, y que la tarea quede actualizada con el estado de implementación y de publicación.

## Qué entrega

- Una matriz de decisión con el patrón de rama y de mensaje para cada tipo de cambio.
- Nombres de rama y mensajes de cambio propuestos, con la clave de la tarea y una marca visual del tipo de cambio según el catálogo oficial de símbolos.
- Un texto de solicitud de revisión con resumen del cambio, enlace a la tarea, riesgos, revisión de seguridad y plan de reversión.
- Un paquete de entrega por tarea con rama prevista, cambios planificados y notas de revisión.
- Criterios de validación de nombres de rama y de mensajes, para que el equipo los revise a mano o los automatice después.

## Listo cuando

- Toda rama de implementación tiene una tarea válida asociada, sin excepciones.
- Cada cambio trata una sola cosa clara y se puede revertir sin daño colateral.
- Un revisor identifica el tipo de cambio y la tarea desde el asunto en pocos segundos.
- Las solicitudes de revisión a ramas protegidas incluyen riesgos, pruebas y plan de reversión.
- La ruta de requisito a código publicado se reconstruye desde el historial en minutos.
- Ningún texto visible contiene credenciales ni datos sensibles.

## Reparto

- La skill describe el método, los patrones y los criterios; quien la usa ejecuta los comandos, crea las ramas y actualiza las tareas.
- La skill no ejecuta nada sobre el repositorio ni sobre el sistema de seguimiento por sí misma.
- La automatización de la validación de nombres y mensajes es un entregable aparte: requiere el sí de Argenis y una revisión de seguridad previa, y no forma parte de este borrador.
- Las decisiones de fusionar, publicar o revertir las toma el responsable del equipo, no la skill.

Aprobación por riesgo: MEDIO
