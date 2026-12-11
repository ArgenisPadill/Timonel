# replica-test — borrador propio de Timonel

## Qué es

Esta skill recorre cada flujo del clon y lo prueba buscando errores: un plan de pruebas generado desde los flujos del mapa, con caminos felices y casos borde, pruebas de extremo a extremo donde se pueda, recorrido manual donde no, y reportes de errores en un formato fijo con severidad, pasos y evidencia. Su centro es probar el clon, no la original: nunca se prueba, se fuerza ni se ataca con guiones los servidores de la aplicación original.

## Cuándo se usa

- Cuando el usuario quiere probar su clon, encontrar errores o hacer control de calidad
- Cuando pide pruebas de extremo a extremo o recorrer todos los flujos
- Después de la construcción o del servidor

## Método

1. Escribir el plan: por cada flujo del mapa, el camino feliz (pasos y qué debe ver el usuario al final), los casos borde que apliquen (entrada vacía, entrada muy larga, emojis y acentos, dos pestañas a la vez, doble clic en enviar, botón atrás a mitad de flujo, recarga a mitad de flujo, red lenta, sin conexión, sesión expirada, datos de un segundo usuario que deben ser invisibles, zonas horarias y horario de verano, ancho móvil, solo teclado, etiquetas para lector de pantalla) y los casos negativos (contraseña incorrecta, tarjeta rechazada en modo de pruebas, permiso denegado, registro borrado). Numerar cada caso por flujo y tipo.
2. Automatizar lo que se pueda: una especificación por flujo contra el servidor local de desarrollo con datos de ejemplo, usando roles y etiquetas para los selectores, nunca clases de estilo. Cada especificación falla ante errores de consola, ante cualquier respuesta de error del servidor y con una revisión automática de accesibilidad en cada pantalla.
3. Recorrer a mano el resto: lo que no se puede automatizar (llegada de correos, inicio con proveedores reales, pagos de extremo a extremo, defectos visuales) se pasa con el navegador sobre el clon local, capturando cada paso, o se entrega al usuario como lista de comprobación y se esperan sus respuestas.
4. Reportar cada error en el documento de errores con el formato fijo: identificador, severidad, pasos exactos, esperado, real y evidencia. Severidad: el nivel más alto es pérdida de datos, agujero de seguridad, pagos mal o flujo central bloqueado; luego una función rota sin atajo; luego rota con atajo o visiblemente mal; y por último lo cosmético. Solo se reporta lo reproducido; lo que podría ser un problema va en una lista aparte de cosas por revisar.
5. Corregir en ciclo: primero los dos niveles más altos. Por cada corrección: escribir primero la prueba que falla, corregir, verla pasar y conservar la prueba. Volver a correr toda la suite después de cada grupo de correcciones. Actualizar el documento de errores con el cambio que corrigió cada uno.

## Qué entrega

- Plan de pruebas con casos numerados por flujo
- Especificaciones de extremo a extremo y recorrido manual documentado
- Documento de errores con severidad, pasos y evidencia
- Resumen: casos corridos, pasados y fallidos, errores por severidad y corregidos hasta ahora

## Listo cuando

- Cada flujo del mapa tiene su camino feliz, sus casos borde y sus casos negativos
- Cada especificación falla ante errores de consola, respuestas de error del servidor y problemas de accesibilidad
- Cada error reportado está reproducido y tiene su severidad, pasos y evidencia
- No queda ningún error del nivel más alto abierto, y nada se entrega con uno abierto

## Reparto

- La skill planea, automatiza, recorre y reporta los errores
- El usuario recorre lo manual que la skill no puede cubrir y decide qué se corrige primero
- La skill prueba el clon, nunca la original; usar la original a mano, como un usuario normal, para ver cómo se comporta, está permitido

Aprobación por riesgo: MEDIO
