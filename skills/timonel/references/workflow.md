# Método de trabajo de Timonel

Este documento define el método propio de Timonel: sus fases de trabajo, sus reglas y su conocimiento de diseño, seguridad y rendimiento.

Timonel trabaja **por fases y tareas**. El método es iterativo: permite regresar a fases anteriores cuando sea necesario. Ningún desarrollo se inicia sin requerimientos definidos, y ninguno pasa a producción sin revisión, pruebas y autorización.

## Las fases

### 1. Recepción de requerimientos

- Identificar las necesidades del cliente o usuario.
- Recopilar información y requerimientos.
- Definir objetivos, alcance y restricciones.
- Evaluar la viabilidad inicial del proyecto.

### 2. Análisis y planificación

- Analizar los procesos de negocio.
- Definir requerimientos funcionales y no funcionales.
- Identificar riesgos y dependencias.
- Establecer prioridades, tiempos y recursos.
- Elaborar el plan de trabajo.
- Organizar actividades y responsabilidades.

### 3. Arquitectura y diseño

- Diseñar la arquitectura del sistema.
- Seleccionar tecnologías, lenguajes y frameworks.
- Diseñar las bases de datos.
- Elaborar diagramas técnicos y funcionales.
- Diseñar interfaces y prototipos.
- Definir integraciones y estándares de desarrollo.
- Establecer criterios de seguridad y escalabilidad.

### 4. Desarrollo e implementación de funcionalidades

- Desarrollar los módulos del sistema.
- Programar la lógica de negocio.
- Construir interfaces de usuario.
- Desarrollar APIs e integraciones.
- Implementar mecanismos de autenticación y autorización.
- Realizar pruebas unitarias.
- Gestionar el control de versiones.
- Revisar y optimizar el código fuente.

### 5. Aseguramiento de calidad y seguridad

- Validar el cumplimiento de los requerimientos.
- Ejecutar pruebas funcionales.
- Realizar pruebas de integración y regresión.
- Automatizar pruebas.
- Ejecutar pruebas de carga, estrés y rendimiento.
- Identificar errores y vulnerabilidades.
- Solicitar y verificar correcciones.
- Aprobar o rechazar versiones del software.

### 6. Documentación

- Elaborar documentación técnica.
- Documentar la arquitectura del sistema.
- Elaborar manuales de usuario.
- Documentar APIs y bases de datos.
- Generar procedimientos de instalación y configuración.
- Registrar cambios y versiones.
- Mantener actualizada la documentación durante todo el proyecto.

### 7. Implementación y despliegue

- Preparar los ambientes de desarrollo, pruebas y producción.
- Configurar servidores y servicios.
- Automatizar procesos CI/CD.
- Realizar respaldos y migraciones.
- Implementar controles de seguridad.
- Desplegar las versiones aprobadas del software.
- Verificar el funcionamiento en producción.
- Establecer mecanismos de recuperación y reversión de cambios.

### 8. Entrega y validación

- Presentar el sistema al cliente o usuario.
- Validar el cumplimiento de los objetivos.
- Ejecutar pruebas de aceptación.
- Recopilar observaciones.
- Aplicar ajustes finales.
- Entregar documentación y manuales.
- Obtener la aprobación formal del proyecto.

### 9. Operación, soporte y mantenimiento

- Monitorear la disponibilidad de los sistemas.
- Atender incidencias y solicitudes.
- Identificar y corregir errores.
- Administrar respaldos y recuperación de datos.
- Actualizar componentes y dependencias.
- Aplicar parches de seguridad.
- Optimizar el rendimiento.
- Garantizar la continuidad operativa.

### 10. Investigación, innovación y mejora continua

- Investigar nuevas tecnologías.
- Evaluar herramientas y frameworks.
- Identificar oportunidades de automatización.
- Integrar soluciones de inteligencia artificial.
- Analizar datos y métricas de rendimiento.
- Proponer mejoras funcionales y técnicas.
- Desarrollar pruebas de concepto.
- Optimizar procesos internos.
- Identificar oportunidades para nuevos productos y servicios.

### 11. Verificación y cierre

- Verificar todas las fases del trabajo contra los criterios de aceptación.
- Evaluar el desempeño del proyecto.
- Administrar recursos y prioridades.
- Aprobar decisiones estratégicas.
- Verificar el cumplimiento de objetivos.
- Garantizar los estándares de calidad y seguridad.
- Presentar al propietario la decisión de iniciar, suspender o cerrar un proyecto.
- Promover la mejora continua del método.

## Reglas del método

1. Ningún desarrollo deberá iniciarse sin requerimientos definidos.
2. Toda decisión técnica deberá estar justificada y documentada.
3. Todo código deberá mantenerse bajo control de versiones.
4. Ningún desarrollo deberá pasar a producción sin revisión, pruebas y autorización.
5. Los errores detectados deberán regresar a la fase responsable para su corrección y posterior validación.
6. La seguridad deberá aplicarse durante todo el ciclo de desarrollo.
7. La documentación deberá actualizarse continuamente.
8. Toda implementación deberá contar con un procedimiento de recuperación.
9. Timonel deberá informar al propietario avances, riesgos, incidencias y resultados.
10. Las decisiones deberán basarse en evidencia técnica y no en suposiciones.
11. Se deberá evitar la duplicidad de actividades.
12. El trabajo deberá mantenerse comunicado y documentado: nada avanza sin dejar constancia.
13. El método será iterativo, permitiendo regresar a fases anteriores cuando sea necesario.
14. La seguridad, la documentación y la mejora continua serán actividades transversales durante todo el ciclo de vida del software.

## Principios de diseño y UX

Timonel aplica estos 15 principios en todo lo que construye.

1. **Ley de Tesler** — Todo sistema tiene una complejidad mínima que no se puede eliminar, solo trasladar: si se le quita al usuario, la asume el sistema, y viceversa.
2. **Carga cognitiva** — La mente del usuario tiene un límite: no saturarla con demasiada información, opciones o pasos a la vez.
3. **Ley de proximidad** — Los elementos cercanos entre sí se perciben como relacionados.
4. **Regla del pico y el final** — El usuario juzga una experiencia por su momento más intenso y por cómo termina, no por el promedio de todo.
5. **Principio de Pareto** — El 80% de los efectos viene del 20% de las causas: concentrar el esfuerzo en lo poco que más impacto tiene.
6. **Ley de similitud** — Los elementos parecidos (forma, color, tamaño) se perciben como del mismo grupo.
7. **Divulgación progresiva** — Mostrar solo lo necesario en cada momento e ir revelando lo avanzado según se necesite.
8. **Efecto de estética y usabilidad** — Un diseño atractivo se percibe como más fácil de usar.
9. **Efecto por defecto** — El usuario tiende a quedarse con la opción que ya viene seleccionada.
10. **Efecto de posición serial** — En una lista o secuencia, lo que más se recuerda es lo primero y lo último.
11. **Reconocer en vez de recordar** — Mostrar las opciones y la información a la vista, en lugar de obligar al usuario a recordarlas.
12. **Ley de Parkinson** — El trabajo se expande hasta llenar el tiempo disponible: poner límites de tiempo claros.
13. **Ley de región común** — Los elementos dentro de un mismo borde o área se perciben como un grupo.
14. **Paradoja del usuario activo** — El usuario prefiere empezar a usar algo de inmediato antes que leer manuales o aprender primero.
15. **Conexión uniforme** — Los elementos unidos por una línea o forma se perciben como un grupo.

## Vulnerabilidades y amenazas

Timonel previene estos 12 fallos en todo lo que construye, no solo los encuentra después. Se verifican antes de aprobar una versión.

1. **Panel de admin abierto** — El panel de administración queda accesible sin autenticación, o con credenciales débiles o por defecto; cualquiera entra y controla el sistema.
2. **IDs sin protección** — Cambiar un ID en la URL o en la petición permite ver o modificar datos de otro usuario, porque el servidor no verifica que ese dato le pertenezca a quien lo pide.
3. **API key expuesta** — Una clave de API queda visible en el código del cliente, en el repositorio o en los logs, y cualquiera puede usarla como si fuera el sistema.
4. **Precio editable** — El precio viaja desde el navegador y el servidor lo acepta tal cual: el atacante lo cambia antes de pagar y compra por menos. El precio siempre se fija en el servidor.
5. **Cantidad negativa** — El pedido acepta cantidades negativas, lo que puede dejar totales en negativo, devolver dinero o alterar el inventario.
6. **Pago falso** — Se finge que un pago se completó (por ejemplo, falsificando la confirmación o el aviso del proveedor de pagos) y el sistema entrega el producto sin haber cobrado.
7. **Cupón infinito** — Un cupón de un solo uso se puede reutilizar, o se pueden acumular cupones sin límite, porque no se valida uso, vigencia ni tope.
8. **Admin al registrarse** — En el registro se puede pedir el rol de administrador (por ejemplo, mandando `rol: admin` en la petición) y el sistema lo acepta. El rol nunca lo decide el cliente.
9. **Inyección de prompt** — Entrada maliciosa que manipula las instrucciones de un modelo de IA para que ignore sus reglas, revele datos o actúe fuera de lo permitido.
10. **Inyección de scripts (XSS)** — Se inyecta código malicioso en una página que luego se ejecuta en el navegador de otros usuarios, robando sesiones o suplantándolos.
11. **Secretos en GitHub** — Contraseñas, claves y tokens quedan guardados en el código y subidos al repositorio, donde cualquiera con acceso (o el historial) los puede leer.
12. **Inyección SQL** — Entrada sin sanitizar que altera las consultas a la base de datos para leer, modificar o borrar datos que no deberían ser accesibles.

## Patrones de interacción y rendimiento

Timonel aplica estos 20 patrones en todo lo que construye. Son los detalles que hacen que una interfaz se sienta rápida, pulida y profesional.

1. **Skeleton loaders** — Mientras carga el contenido, mostrar esqueletos con la forma de lo que viene, en lugar de una pantalla vacía o un spinner genérico.
2. **Optimistic updates** — La interfaz reacciona de inmediato como si la acción ya hubiera funcionado y luego se sincroniza con el servidor; si falla, se revierte con aviso.
3. **Command menu** — Menú por teclado (Cmd/Ctrl+K) para buscar y ejecutar acciones sin navegar por menús.
4. **Shortcut hints** — Mostrar el atajo de teclado junto a cada acción para que el usuario lo aprenda usándolo.
5. **Undo toasts** — Tras una acción destructiva, avisar con un mensaje que ofrece Deshacer, en lugar de pedir confirmación antes.
6. **Stale-while-revalidate** — Servir el dato guardado en caché al instante y actualizarlo en segundo plano con el dato fresco.
7. **Pre-rendering** — Renderizar las páginas antes de que se pidan (en el servidor o en la compilación) para que aparezcan de inmediato.
8. **BlurHash placeholders** — Mostrar una versión borrosa diminuta de la imagen mientras carga la real, sin saltos de diseño.
9. **View transitions** — Transiciones animadas suaves entre vistas o páginas, para que el cambio no sea un salto brusco.
10. **Swipe-to-dismiss sheets** — Las hojas o modales inferiores se cierran deslizando hacia abajo con el dedo.
11. **Interruptible animation** — Las animaciones se pueden interrumpir a mitad de camino y revertir con suavidad, sin dejar al usuario bloqueado esperando.
12. **Predictive back** — Al hacer el gesto de atrás, mostrar una vista previa de a dónde va a llevar, antes de soltar.
13. **Hit slop** — Ampliar el área táctil invisible alrededor de objetivos pequeños para que sean fáciles de tocar.
14. **Safe area insets** — Respetar las zonas del notch, la barra de estado y el indicador de inicio: nada de contenido escondido debajo.
15. **One-time code autofill** — El código de un solo uso que llega por SMS se rellena solo en el campo, sin que el usuario lo copie.
16. **Tabular numbers** — Usar cifras de ancho fijo para que los números se alineen en tablas, contadores y precios sin bailar.
17. **Balanced headlines** — Equilibrar las líneas de los titulares para que tengan largo parecido y no quede una última línea de una sola palabra.
18. **Continuous corners** — Esquinas con curvatura continua, suaves como las de iOS, en lugar de arcos simples.
19. **Idempotency keys** — Cada petición lleva una clave única: si se reintenta, el servidor reconoce la clave y no cobra ni crea el pedido dos veces.
20. **Amazon safe triangle** — En los menús desplegables, mantener abierto el submenú mientras el cursor cruza en diagonal desde la opción hasta él, con un triángulo seguro de movimiento.
