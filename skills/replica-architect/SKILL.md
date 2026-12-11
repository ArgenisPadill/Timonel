# replica-architect — borrador propio de Timonel

## Qué es

Esta skill planea la pila tecnológica, el esquema de base de datos y la interfaz de programación de una reconstrucción, a partir del mapa que escribió la skill de reconocimiento. Su centro es la decisión aburrida y bien hecha: tecnología gestionada, documentada y barata con cero usuarios, una sola base de datos y sin microservicios. La reconstrucción no necesita la arquitectura de la original, necesita sus funciones.

## Cuándo se usa

- Cuando el usuario quiere planear la reconstrucción, elegir la pila o diseñar la base de datos
- Cuando pide el esquema, la interfaz de programación o la arquitectura de su versión de una aplicación
- Después de que la skill de reconocimiento termina el mapa

## Método

1. Leer el mapa de reconstrucción y la matriz de funciones. Si no hay mapa, parar y hacer primero el reconocimiento: planear desde la memoria de lo que hace una aplicación es como se pierde la mitad.
2. Elegir la pila por capas, usando lo que el usuario ya conoce si lo tiene; si no, la opción por defecto, y escribir cada elección con una línea de por qué: aplicación web, estilos, móvil, base de datos, capa de acceso a datos, autenticación, pagos, correo, trabajos programados, archivos y alojamiento. Una sola base de datos.
3. Convertir el modelo de datos inferido en un esquema real. Para cada tabla: identificador único, fechas de creación y actualización, columna de propietario en todo lo que un usuario posee, claves foráneas con su regla de borrado decidida, índices en cada clave foránea y en cada columna por la que se filtra u ordena, restricciones para los campos de estado, horas en tiempo universal con zona horaria, dinero en centavos enteros con su moneda, y reglas de acceso (seguridad a nivel de fila donde el alojamiento lo dé, o una comprobación de autorización por consulta en la capa de datos, escrita en el documento).
4. Resolver como problema de base de datos las restricciones duras que encontró el reconocimiento: que dos personas no puedan reservar el mismo hueco es un problema de restricción o índice único, no de interfaz.
5. Listar la interfaz de programación por flujo del mapa: por cada ruta o acción, método y ruta, qué hace, quién puede llamarla, entrada, salida y flujo. Más las notificaciones entrantes (pagos, proveedores de calendario) y salientes, y los trabajos en segundo plano (recordatorios, sincronización, limpieza) con su horario. Solo interfaces oficiales y públicas, con las claves propias del usuario. Nunca los puntos privados de la aplicación original, aunque sean visibles en un navegador.
6. Escribir una línea por cada parte delicada que aplique: zonas horarias y horario de verano, idempotencia (las notificaciones llegan dos veces), condiciones de carrera, límites de uso, tamaño de archivos, búsqueda, tiempo real, trabajo sin conexión, entrega de correo, varios inquilinos y borrado de datos por privacidad.
7. Ordenar la construcción: primero la rebanada vertical (el ciclo central de extremo a extremo, feo pero funcionando, para probar la pila); luego los imprescindibles de la matriz por área; luego los recomendables y los opcionales; y al final las correcciones que encuentre la skill de investigación de usuarios. Cada hito lista sus pantallas, tablas y rutas.

## Qué entrega

- Documento de arquitectura con la pila elegida y sus motivos, el esquema, la interfaz de programación y el orden de construcción
- Esquema de base de datos como texto de migración, con sus reglas de acceso escritas
- Resumen: la pila en una línea, conteo de tablas, conteo de rutas, las tres partes más arriesgadas y el paso siguiente

## Listo cuando

- Cada capa de la pila tiene su elección y su motivo, y hay una sola base de datos
- Cada tabla tiene propietario, reglas de borrado decididas, índices y reglas de acceso escritas
- Cada ruta está listada por flujo, con quién puede llamarla y qué recibe y devuelve
- Las restricciones duras están resueltas en la base de datos, no en la interfaz
- El orden de construcción empieza por la rebanada vertical del ciclo central

## Reparto

- La skill planea, escribe el esquema y ordena la construcción
- El usuario elige la pila si ya tiene una, y decide el alcance con el mapa
- La skill no planea sin mapa de reconocimiento y no usa interfaces privadas de la aplicación original

Aprobación por riesgo: MEDIO
