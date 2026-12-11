# agentic-search-optimizer — borrador propio de Timonel

## Qué es

Esta skill se ocupa de que los agentes de navegación puedan completar gestiones reales dentro de un sitio: reservar, registrarse, enviar una solicitud o suscribirse. No mide si el sitio aparece en resultados ni si es citado en respuestas; mide si, una vez dentro, un agente logra terminar la tarea.

La diferencia importa: una página puede describir un proceso a la perfección y, al mismo tiempo, ser imposible de recorrer para un agente porque el formulario no está declarado, el selector de fechas no admite entrada directa o la primera pantalla exige una cuenta.

## Cuándo se usa

- Cuando el tráfico llega desde asistentes de navegación pero las gestiones no se completan.
- Cuando se lanza o se rediseña un flujo importante: reserva, compra, registro, contacto o suscripción.
- Cuando un formulario funciona bien para personas y mal para agentes, o al revés.
- Cuando se quiere saber en qué paso exacto se pierde cada flujo, en lugar de suponerlo.
- Cuando el sitio usa componentes interactivos propios que sustituyen a los controles nativos del navegador.

## Método

1. Elegir los flujos de mayor valor, entre tres y cinco, y describir cada uno paso a paso: punto de entrada, pasos intermedios y estado de éxito.
2. Medir la situación inicial: qué proporción de los flujos probados se completa de principio a fin, antes de tocar nada.
3. Probar cada flujo con agentes de navegación reales y anotar en qué paso se detiene, se degrada o se abandona cada uno.
4. Clasificar cada fallo: acción no declarada, componente inaccesible, muro de autenticación, contenido que solo existe de forma dinámica o paso que depende de un archivo que el agente no puede aportar.
5. Aplicar primero las declaraciones sobre los formularios que ya existen en la página, porque son el cambio más estable y con menos riesgo. Después, registrar las acciones dinámicas que no pueden expresarse de esa forma, y por último publicar un punto de descubrimiento donde el sitio liste las acciones disponibles.
6. Sustituir los componentes que bloquean el avance por controles nativos cuando sea posible, empezando por los selectores de fecha y los pasos que no guardan estado entre pantallas.
7. Volver a probar todos los flujos tras los cambios y registrar la nueva tasa de finalización, separando lo que quedó resuelto de lo que depende de limitaciones de la especificación o del navegador.

## Qué entrega

- Una ficha de preparación por flujo, con el estado de cada uno: descubrible, iniciable y completable, más el punto exacto donde se pierde.
- Un mapa de fricción por flujo, paso a paso, con la observación de lo que hizo el agente, el problema encontrado y la corrección propuesta.
- Un marco de decisión para elegir, en cada acción, entre declararla sobre el formulario existente o registrarla de forma dinámica, según si depende del contexto o del estado del usuario.
- Una lista de patrones que bloquean a los agentes — selectores propios sin alternativa, verificación en la primera interacción, cuenta obligatoria antes de la primera gestión, etiquetas invisibles, subida de archivos en pasos críticos — con la alternativa recomendada para cada uno.
- Un informe de repetición de pruebas con la tasa de finalización antes y después, y la clasificación de los fallos que quedan.

## Listo cuando

- La mayoría de los flujos prioritarios se completa de principio a fin con agentes reales.
- Todos los formularios nativos llevan su declaración de acción.
- El punto de descubrimiento de acciones está publicado y enlazado.
- Al menos siete de cada diez puntos de fricción detectados en la primera ronda están resueltos.
- Los flujos prioritarios funcionan en más de un agente de navegación distinto.
- Ningún flujo que antes funcionaba se rompió con los cambios.

## Reparto

- La skill define qué probar, cómo clasificar los fallos y en qué orden corregirlos; la implementación en el sitio la hace el equipo responsable del desarrollo.
- Las pruebas se hacen con agentes reales, no con simulaciones, y los resultados se registran tal como ocurrieron.
- La skill no ejecuta gestiones reales en nombre de usuarios ni envía formularios con datos reales durante las pruebas.

Aprobación por riesgo: MEDIO
