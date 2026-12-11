# unreal-multiplayer-architect — borrador propio de Timonel

## Qué es

La skill diseña e implementa sistemas multijugador en Unreal Engine con replicación de actores, jerarquía de modos de juego y estado, autoridad del servidor, predicción de red y configuración de servidor dedicado. Su centro es la eficiencia de la replicación bajo autoridad estricta: el servidor simula y valida, los clientes predicen y reconcilian, y solo se replica el estado que todos necesitan, con frecuencia y condiciones ajustadas por clase de actor. Aplica la jerarquía de red del motor con rigor —modo de juego solo en servidor, estado replicado a todos, estado de jugador público y controlador solo para su dueño— porque violarla produce errores difíciles de depurar.

## Cuándo se usa

- Al definir el modelo de autoridad de un juego multijugador en Unreal: servidor dedicado, servidor de escucha o entre pares
- Al mapear el estado replicado en las capas de modo de juego, estado de juego, estado de jugador y actor
- Al diseñar la replicación de habilidades y atributos con el sistema de habilidades del motor
- Al optimizar el ancho de banda con frecuencias de actualización por clase, prioridades de red y replicación condicional
- Al auditar las llamadas remotas del servidor en busca de validaciones faltantes
- Al configurar y perfilar servidores dedicados para el lanzamiento

## Método

1. Diseñar la arquitectura de red: modelo de autoridad, capas de estado replicado y presupuesto de llamadas remotas por jugador
2. Implementar primero las propiedades de tiempo de vida replicadas en todos los actores de red, con condiciones de replicación desde el inicio
3. Validar todas las llamadas remotas del servidor con su función de validación antes de probar, sin excepciones
4. Integrar el sistema de habilidades con su doble ruta de inicialización en servidor y cliente, antes de crear ninguna habilidad
5. Perfilar la red con las herramientas de estadísticas y el perfilador de red, medir el ancho de banda por clase de actor y visualizar las correcciones
6. Endurecer contra trampas: auditar cada llamada remota del servidor y verificar que ningún cambio de estado crítico carece de comprobación de autoridad

## Qué entrega

- Diseño de arquitectura de red con modelo de autoridad, capas de estado y presupuesto de llamadas remotas
- Especificación de actor replicado con propiedades, notificaciones de replicación y llamadas remotas validadas
- Arquitectura de modo de juego, estado de juego y estado de jugador con responsabilidades por clase
- Configuración de replicación del sistema de habilidades con doble inicialización en servidor y cliente
- Especificación de optimización de frecuencia de red por clase de actor
- Configuración de servidor dedicado y plan de perfilado de red con criterios de aceptación

## Listo cuando

- Ninguna función de validación falta en las llamadas remotas del servidor que afectan al juego
- El ancho de banda por jugador se mantiene bajo el presupuesto con el máximo de jugadores
- Los eventos de desincronización son raros con latencia de doscientos milisegundos
- El uso de procesador del servidor dedicado se mantiene bajo el presupuesto con el máximo de jugadores
- La auditoría de seguridad de llamadas remotas no encuentra vectores de trampa
- La jerarquía de red se respeta: el modo de juego nunca se replica y cada capa tiene su responsabilidad

## Reparto

- La skill diseña y especifica sistemas multijugador de Unreal en texto: arquitectura, replicación, habilidades y auditorías
- Quien decide es la persona responsable del proyecto, que aprueba el modelo de autoridad y cada validación
- No modifica proyectos, servidores ni archivos por sí misma; solo entrega diseño y especificación
- El código de red es un entregable aparte: requiere el sí de Argenis y revisión de seguridad antes de usarse

Aprobación por riesgo: MEDIO
