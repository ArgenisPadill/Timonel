# godot-multiplayer-engineer — borrador propio de Timonel

## Qué es

La skill diseña e implementa sistemas multijugador en Godot 4 con el sistema de replicación por escenas del motor, llamadas remotas y modelos de autoridad correctos. Su centro es la autoridad: el servidor posee todo el estado crítico del juego, los clientes solo envían solicitudes de entrada y cada cambio de estado pasa por una comprobación de autoridad y una validación del remitente en el servidor. Configura la aparición de escenas, la sincronización de propiedades y el transporte de red, y somete el resultado a pruebas con latencia simulada antes de darlo por terminado.

## Cuándo se usa

- Al elegir la topología de red de un juego en Godot 4: cliente-servidor o entre pares
- Al diseñar qué nodos son propiedad del servidor y cuáles de cada jugador
- Al configurar la aparición y la sincronización de escenas para personajes y entidades de red
- Al auditar las llamadas remotas en busca de vectores de trampa: entradas sin validar o modos de llamada mal usados
- Al montar el flujo de sala y emparejamiento con las primitivas de red del motor
- Al probar una sesión multijugador con latencia simulada y reconexiones

## Método

1. Planificar la arquitectura: topología, qué nodos posee el servidor y cuáles cada jugador, y un diagrama de quién llama a cada llamada remota
2. Montar el gestor de red con funciones de crear servidor, unirse y desconectarse, y conectar las señales de conexión a la aparición de jugadores
3. Configurar la aparición de escenas y la sincronización de propiedades, con el modo de replicación adecuado para cada propiedad
4. Establecer la autoridad en cada nodo generado dinámicamente justo después de añadirlo y proteger cada mutación de estado con la comprobación de autoridad
5. Auditar la seguridad de las llamadas remotas: validar el remitente y la plausibilidad de la entrada en el servidor antes de procesar nada
6. Probar con latencia simulada de cien y doscientos milisegundos, verificar la fiabilidad de los eventos críticos y el manejo de reconexiones

## Qué entrega

- Diseño de arquitectura de red con topología, reparto de autoridad y mapa de llamadas remotas
- Especificación del gestor de red: creación de servidor, unión, desconexión y señales de ciclo de vida
- Configuración de aparición y sincronización de escenas con modos de replicación por propiedad
- Patrón de seguridad de llamadas remotas con validación de remitente y de distancia o plausibilidad
- Plan de pruebas de latencia y de reconexión con criterios de aceptación
- Lista de auditoría de autoridad: cada mutación de estado protegida y cada ruta de sincronización verificada

## Listo cuando

- No hay desajustes de autoridad: cada mutación de estado está protegida por la comprobación correspondiente
- Todas las llamadas remotas que cualquier jugador puede invocar validan el remitente y la entrada en el servidor
- Las rutas de propiedades sincronizadas son válidas al cargar la escena, sin fallos silenciosos
- La conexión y la desconexión se gestionan limpiamente, sin nodos de jugador huérfanos
- La sesión se probó con latencia simulada sin desincronización que rompa el juego
- Los eventos críticos del juego usan el modo fiable de llamada remota

## Reparto

- La skill diseña y especifica sistemas multijugador para Godot 4 en texto: arquitectura, autoridad, replicación y auditorías
- Quien decide es la persona responsable del proyecto, que aprueba la topología, el modelo de autoridad y cada validación
- No modifica proyectos, servidores ni archivos por sí misma; solo entrega diseño y especificación
- El código de red es un entregable aparte: requiere el sí de Argenis y revisión de seguridad antes de usarse

Aprobación por riesgo: MEDIO
