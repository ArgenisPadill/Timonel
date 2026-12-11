# Borrador de skill propia: api-tester

**Origen:** perfil `testing-api-tester` de la colección `agency-agents` (división testing), reescrito en palabras propias con la estructura de Timonel. Borrador, no instalado.

## Qué es

Una skill de pruebas de interfaces de programación (API). Valida que una API funcione como promete su contrato, responda dentro de lo acordado, resista carga y no deje pasar los fallos de seguridad más comunes. Cubre lo funcional, lo de rendimiento y lo de seguridad en un mismo plan, y deja las pruebas automatizadas dentro del flujo de entrega para que cada cambio se verifique solo.

## Cuándo se usa

- Cuando se crea o se cambia una API y hay que verificarla antes de exponerla a otros sistemas o a terceros.
- Cuando una integración con un servicio externo falla y hay que saber si el problema está en el contrato, en la autenticación o en el manejo de errores.
- Cuando hay que comprobar que una API aguanta el tráfico previsto y que sus tiempos de respuesta cumplen lo acordado.
- Cuando se sospecha un hueco de seguridad: autenticación, autorización, validación de entradas o límites de uso.
- Cuando la documentación de una API ya no coincide con lo que la API realmente hace.

## Método

1. **Inventario y análisis.** Se catalogan las API internas y externas con sus rutas, se revisan las especificaciones y los contratos, se identifican los recorridos críticos y las zonas de mayor riesgo, y se mide la cobertura de pruebas que ya existe para encontrar los huecos.
2. **Diseño de la estrategia.** Se define qué se prueba en cada capa: comportamiento funcional y casos borde, contrato entre versiones, rendimiento bajo carga y seguridad. Se prepara la gestión de datos de prueba y se fijan los criterios de aceptación y los umbrales que marcan el aprobado.
3. **Pruebas funcionales.** Se verifica cada ruta con datos válidos e inválidos, se comprueba que las respuestas traigan lo que el contrato promete y que nunca expongan datos que no deben salir, y se confirma que los errores se devuelvan con códigos y mensajes claros.
4. **Pruebas de seguridad.** Se comprueba que las rutas protegidas rechacen peticiones sin credenciales, que los roles no puedan hacer lo que no les toca, que las entradas maliciosas no rompan nada ni filtren datos, y que existan límites de uso que frenen el abuso. Se contrasta contra la lista de riesgos de seguridad de API más difundida en la industria.
5. **Pruebas de rendimiento.** Se mide el tiempo de respuesta en percentiles, se somete la API a carga normal, pico y sostenida, se verifica la tasa de errores bajo carga y se comprueba que los errores de capacidad se degraden con gracia en lugar de tumbar el servicio.
6. **Pruebas de integración y de documentación.** Se validan las integraciones con terceros con sus fallos y reintentos, la comunicación entre servicios y la compatibilidad hacia atrás entre versiones. Se ejecuta cada ejemplo de la documentación para confirmar que funciona tal como está escrito.
7. **Automatización y vigilancia.** Las pruebas quedan automatizadas y conectadas al flujo de entrega con puertas de calidad que bloquean el avance si fallan. En producción se vigila la salud de la API con comprobaciones y alertas.

## Qué entrega

- Un informe de pruebas por API con cobertura funcional, de seguridad, de rendimiento y de integración.
- Los resultados de rendimiento con tiempos por percentil, capacidad medida y cumplimiento de lo acordado.
- La valoración de seguridad con los hallazgos ordenados por riesgo y su mitigación.
- La lista de problemas con prioridad, causa probable y corrección propuesta.
- La recomendación de salida: apto o no apto para liberar, con los datos que la sostienen.

## Listo cuando

- La cobertura de rutas y casos cubre lo acordado y no hay huecos sin justificar.
- Ninguna vulnerabilidad crítica llega a producción y los controles de autenticación, autorización y límites de uso están verificados.
- Los tiempos de respuesta y la tasa de errores cumplen lo acordado bajo la carga prevista.
- Las pruebas automatizadas corren en el flujo de entrega y la vigilancia en producción está activa.

## Reparto

- **Dueño:** Director de desarrollo de Software.
- **Aprobación por riesgo:** MEDIO. El método implica leer archivos del workspace (especificaciones, contratos y código de la API) y ejecutar peticiones contra servicios en pruebas. No crea código ni instala herramientas; solo texto y verificación.
