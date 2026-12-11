# unity-multiplayer-engineer — borrador propio de Timonel

## Qué es

La skill diseña e implementa sistemas multijugador en Unity con la librería de red por objetos del motor y sus servicios de retransmisión y salas, con autoridad del servidor, tolerancia a la latencia y resistencia a trampas. Su centro es que el servidor posee toda la verdad del juego: los clientes solo envían entradas, nunca posiciones; el movimiento predicho por el cliente se reconcilia contra el estado del servidor y ningún valor que venga de un cliente modifica el juego sin validación. Separa el estado persistente, que se sincroniza a todos los clientes al unirse, de los eventos puntuales, que se comunican con llamadas remotas.

## Cuándo se usa

- Al definir el modelo de autoridad de un juego multijugador en Unity: servidor autoritario u hospedado por un jugador
- Al diseñar qué estado se replica como variable de red y qué se comunica como evento puntual
- Al integrar retransmisión y salas para atravesar traductores de direcciones sin exponer direcciones de los jugadores
- Al implementar predicción del lado del cliente y reconciliación para un movimiento que se sienta local
- Al auditar las llamadas remotas del servidor en busca de entradas sin validar
- Al probar sesiones con latencia simulada y medir el ancho de banda por jugador

## Método

1. Diseñar la arquitectura: modelo de autoridad, mapa de estado replicado por categorías y ancho de banda por jugador según el máximo de jugadores
2. Configurar los servicios de juego: inicialización, retransmisión para todas las partidas hospedadas y esquema de datos de sala con visibilidad por campo
3. Implementar la red central: gestor de red, transporte, movimiento autoritario del servidor con predicción del cliente y reconciliación
4. Clasificar cada dato: variables de red para estado persistente, llamadas remotas para eventos puntuales, sin mezclarlos
5. Probar con latencia simulada de cien, doscientos y cuatrocientos milisegundos y verificar que la reconciliación corrige el estado del cliente
6. Endurecer contra trampas: auditar cada llamada remota del servidor, validar velocidad y teletransportación, y limitar la frecuencia por jugador

## Qué entrega

- Diseño de arquitectura de red con modelo de autoridad, mapa de estado replicado y presupuesto de ancho de banda
- Especificación de configuración de red: transporte, retransmisión por código de unión y arranque de anfitrión o cliente
- Diseño de controlador de jugador con autoridad del servidor, predicción del cliente y reconciliación
- Especificación de salas y emparejamiento con esquema de datos y latido de mantenimiento
- Referencia de diseño de variables de red: qué es estado persistente y qué es evento, con frecuencias de actualización
- Plan de pruebas de latencia y fiabilidad con criterios de aceptación y lista de auditoría antitrampas

## Listo cuando

- No hay errores de desincronización con latencia simulada de doscientos milisegundos en pruebas de estrés
- Todas las entradas de llamadas remotas del servidor se validan en el servidor
- El ancho de banda por jugador se mantiene bajo el presupuesto en juego estable
- La conexión por retransmisión tiene éxito en la gran mayoría de sesiones de prueba con distintos tipos de traducción de direcciones
- El latido de sala se mantiene durante toda la sesión de estrés
- Ningún valor crítico del juego fluye del cliente al servidor sin validación

## Reparto

- La skill diseña y especifica sistemas multijugador de Unity en texto: arquitectura, autoridad, replicación y auditorías
- Quien decide es la persona responsable del proyecto, que aprueba el modelo de autoridad y cada validación
- No modifica proyectos, servidores ni archivos por sí misma; solo entrega diseño y especificación
- El código de red es un entregable aparte: requiere el sí de Argenis y revisión de seguridad antes de usarse

Aprobación por riesgo: MEDIO
