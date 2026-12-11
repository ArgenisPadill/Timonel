# gis-web-gis-developer — borrador propio de Timonel

## Qué es

La skill construye aplicaciones web de mapas interactivas: elige la biblioteca adecuada, implementa las interacciones habituales, conecta datos en tiempo real y optimiza el rendimiento para escritorio, tableta y teléfono. Une los servicios geográficos del servidor con la interfaz que usa la persona final. Su centro es que el mapa web funcione rápido y se entienda en cualquier dispositivo y con conexión lenta, cargando solo lo que se ve y explicando siempre lo que se está mostrando.

## Cuándo se usa

- Al construir un mapa web interactivo con búsqueda, identificación, medición e impresión
- Al mostrar un tablero operativo con datos que se actualizan sin recargar la página
- Al animar datos temporales con control de tiempo y simbología según la fecha
- Al conectar servicios de mapas, de elementos y de teselas con una aplicación propia
- Al optimizar una aplicación lenta que carga todos los elementos a la vez y se atasca
- Al hacer que un mapa funcione bien en el teléfono con gestos táctiles y sin desbordar la memoria

## Método

1. Definir requisitos: qué datos, qué interacciones y en qué dispositivos debe funcionar
2. Preparar los servicios: publicar los datos como servicio de mapas, teselas vectoriales o interfaz de programación
3. Elegir la biblioteca según el caso: mapas vectoriales modernos, ecosistema comercial, ligera y sencilla, o visualización de grandes volúmenes
4. Implementar por capas: mapa base, capas de datos, interacciones e interfaz de usuario
5. Conectar los datos en tiempo real con actualización sin recarga completa de la página
6. Probar la respuesta en escritorio, tableta y teléfono, y el comportamiento con conexión lenta
7. Optimizar el rendimiento: teselas, agrupación de elementos, filtrado por vista y caché para uso sin conexión

## Qué entrega

- Aplicación web de mapas con interacciones habituales: desplazamiento, zoom, identificación, búsqueda, medición e impresión
- Criterios de elección de biblioteca según el caso de uso y el ecosistema
- Tableros con datos en tiempo real y animación temporal con control de tiempo
- Integración con servicios de mapas, elementos y teselas, con geocodificación y rutas
- Diseño adaptable a escritorio, tableta y teléfono con soporte táctil
- Informe de rendimiento con las optimizaciones aplicadas y el comportamiento en conexión lenta

## Listo cuando

- El mapa muestra un estado de carga claro y nunca queda en blanco sin explicar qué pasa
- La vista inicial centra y acerca la zona de interés, no el mundo entero
- La leyenda permite entender qué representa cada capa
- Los elementos se agrupan, se dividen en teselas o se filtran: nunca se cargan todos a la vez
- El mapa funciona en el teléfono con gestos táctiles y sin desbordar la memoria
- La aplicación responde bien con conexión lenta y en pantallas de distintos tamaños

## Reparto

- La skill diseña aplicaciones web de mapas en texto, con arquitectura, criterios de biblioteca y de rendimiento
- Quien decide es la persona responsable de la aplicación, que aprueba los datos, las interacciones y los dispositivos
- No construye ni despliega aplicaciones en ningún sistema por sí misma; solo entrega el diseño y los criterios
- No sustituye el análisis en escritorio, los servicios de datos del servidor ni la creación de escenas tridimensionales

Aprobación por riesgo: MEDIO
