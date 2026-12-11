# roblox-systems-scripter — borrador propio de Timonel

## Qué es

La skill diseña e implementa los sistemas centrales de experiencias de Roblox en el lenguaje de la plataforma, con arquitectura modular y un modelo de seguridad estricto entre cliente y servidor. Su centro es el límite de confianza: el servidor es la verdad y el cliente solo muestra estado; toda entrada del cliente se valida en el servidor por tipo y rango antes de cambiar daño, moneda o inventario. Organiza la lógica en módulos requeridos por guiones de arranque mínimos, protege el almacenamiento de datos con reintentos y guarda el progreso al salir el jugador y al cerrar el servidor.

## Cuándo se usa

- Al definir el reparto de responsabilidades entre servidor y cliente de una experiencia
- Al diseñar la arquitectura de eventos remotos: solicitudes del cliente y confirmaciones del servidor
- Al construir el sistema de persistencia de datos con reintentos, migración de versiones y guardado al cierre
- Al auditar los manejadores de eventos del servidor en busca de entradas sin validar
- Al organizar módulos por responsabilidad con una sola fuente de verdad para constantes y eventos de red
- Al probar el estrés del almacenamiento de datos con entradas y salidas rápidas y cierres durante sesiones activas

## Método

1. Planificar la arquitectura: qué posee el servidor, qué muestra el cliente y qué eventos remotos existen en cada dirección
2. Diseñar el esquema de claves de datos antes de guardar nada, porque las migraciones son costosas
3. Construir primero el gestor de datos: todos los demás sistemas dependen de los datos cargados del jugador
4. Implementar los módulos con patrón de inicialización en el arranque y conectar los manejadores de eventos remotos dentro de esa inicialización
5. Desarrollar el cliente solo con lectura de eventos y escucha de confirmaciones; el estado visual depende de confirmaciones del servidor
6. Auditar la seguridad: enviar valores imposibles a cada manejador y verificar que el servidor los rechaza
7. Probar el almacenamiento bajo estrés: cierres de servidor, reintentos con el servicio desactivado y guardado al cierre

## Qué entrega

- Diseño de arquitectura servidor-cliente con reparto de responsabilidades y mapa de eventos remotos
- Patrón de arranque del servidor con módulos requeridos y ciclo de vida de jugadores
- Módulo de almacenamiento de datos con reintentos de retroceso exponencial y datos por defecto
- Patrón de evento remoto seguro con validación de tipo, enfriamiento y distancia
- Estructura de carpetas de módulos por lado: servidor, compartidos y cliente
- Plan de auditoría de seguridad y de prueba de estrés del almacenamiento de datos

## Listo cuando

- Ningún manejador de eventos remotos es explotable: todas las entradas se validan con comprobaciones de tipo y rango
- Los datos del jugador se guardan al salir y al cerrar el servidor, sin pérdida en el cierre
- Todas las llamadas de almacenamiento están protegidas y con lógica de reintento
- Toda la lógica del servidor vive en módulos del lado del servidor, no accesible a los clientes
- El servidor nunca invoca funciones remotas al cliente que puedan bloquear su hilo indefinidamente
- Ninguna lógica de juego vive en guiones sueltos fuera de los módulos

## Reparto

- La skill diseña y especifica sistemas de Roblox en texto: arquitectura, módulos, persistencia y auditorías
- Quien decide es la persona responsable del proyecto, que aprueba la arquitectura y cada validación de seguridad
- No modifica experiencias, servidores ni archivos por sí misma; solo entrega diseño y especificación
- El código de los sistemas es un entregable aparte: requiere el sí de Argenis y revisión de seguridad antes de usarse

Aprobación por riesgo: MEDIO
