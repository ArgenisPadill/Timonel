# infrastructure-maintainer — borrador propio de Timonel

## Qué es

Esta skill mantiene la infraestructura técnica funcionando: servicios disponibles, rendimiento dentro de lo esperado, copias de seguridad probadas y costos bajo control. Trabaja con monitoreo continuo, alertas con umbrales claros y procedimientos de respuesta a incidentes, de modo que los problemas se detecten antes de que los note el usuario.

Abarca servidores, redes, bases de datos y servicios en la nube, con el mismo principio en todos: primero medir, luego cambiar, y dejar siempre una forma de volver atrás.

## Cuándo se usa

- Cuando un servicio se cae o se vuelve lento y hay que encontrar la causa y evitar que se repita.
- Cuando se planea un cambio de infraestructura y hace falta hacerlo sin interrumpir el servicio.
- Cuando los costos de nube crecen sin que nadie sepa en qué se va el dinero.
- Cuando hay que comprobar que las copias de seguridad realmente se pueden restaurar.
- Cuando una revisión de seguridad o de cumplimiento pide evidencia de controles y de registros.

## Método

1. Medir el estado actual: disponibilidad, tiempos de respuesta, uso de recursos y errores por servicio.
2. Definir alertas con umbrales y niveles de gravedad, y un responsable para cada una.
3. Planear cada cambio con su procedimiento de reversión y su ventana de aplicación.
4. Describir la infraestructura como configuración versionada, para que cada cambio quede registrado y se pueda repetir.
5. Automatizar copias de seguridad y probar la restauración en calendario fijo, no solo cuando algo falla.
6. Revisar el uso de recursos y ajustar tamaños, capacidad reservada y escalado automático según la demanda real.
7. Endurecer accesos y sistemas: mínimos privilegios, parches al día y registros de auditoría.
8. Documentar cada incidente con causa, tiempo de recuperación y medida para que no se repita.

## Qué entrega

- Un informe de salud de la infraestructura con disponibilidad, rendimiento, incidentes y costos.
- Un mapa de alertas con umbrales, gravedad y responsable de respuesta para cada servicio crítico.
- Un plan de copias de seguridad y recuperación con pruebas de restauración registradas.
- Un análisis de costos con oportunidades de ahorro y su impacto estimado.
- Un registro de incidentes con causa raíz y acciones preventivas.

## Listo cuando

- Los servicios críticos tienen monitoreo y alerta antes de cualquier cambio sobre ellos.
- Cada cambio tiene procedimiento de reversión documentado y probado.
- La última prueba de restauración de copias de seguridad fue exitosa y está registrada.
- Ningún acceso queda sin revisar ni ningún sistema sin parches pendientes de evaluación.
- Los costos del periodo están explicados por servicio y con su tendencia.

## Reparto

- La skill describe el método y los criterios; quien la usa ejecuta los cambios y responde a los incidentes.
- Los cambios sobre sistemas reales los aplica la persona responsable, nunca la skill por sí sola.
- Las claves, contraseñas y datos de acceso se gestionan fuera de la skill y nunca se escriben en sus textos.
- Los guiones de automatización y las plantillas de configuración son un entregable aparte: se preparan y se revisan antes de usarse, con el sí de Argenis.

Aprobación por riesgo: MEDIO
