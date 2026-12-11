# game-audio-engineer — borrador propio de Timonel

## Qué es

La skill diseña e integra sistemas de audio interactivo para videojuegos: efectos de sonido, música adaptativa, voz y audio espacial, a través de sistemas de middleware de audio o del audio nativo del motor. Su centro es que el sonido responda al estado del juego en lugar de sonar igual siempre: cada efecto y cada capa musical se dispara y se transforma según lo que está ocurriendo en la partida. Define presupuestos de voces, memoria y procesamiento, estructuras de eventos con nombres consistentes y parámetros que los sistemas del juego controlan, de modo que el audio comunique el estado del juego, construya emoción y cree presencia sin provocar tirones de rendimiento.

## Cuándo se usa

- Al diseñar la identidad sonora de un juego y decidir qué estados de juego necesitan respuesta de audio propia
- Al integrar efectos, música y voz a través de un sistema de middleware con eventos nombrados y parámetros
- Al construir música adaptativa que cambie de intensidad con el combate, la salud o la exploración
- Al implementar audio espacial con atenuación, oclusión y zonas de reverberación coherentes con el entorno visual
- Al definir y hacer cumplir un presupuesto de audio por plataforma: voces, memoria y tiempo de procesamiento
- Al perfilar el audio en el hardware más modesto y eliminar tirones causados por el sonido

## Método

1. Escribir el documento de diseño de audio: identidad sonora, estados de juego que requieren respuesta y parámetros adaptativos antes de componer nada
2. Establecer la jerarquía de eventos, la estructura de buses y los límites por plataforma antes de importar recursos
3. Implementar cada efecto como contenedor con variación de tono, volumen y repetición, para que nada suene idéntico dos veces
4. Mapear cada estado musical a los sistemas del juego con un diagrama de flujo de parámetros y transiciones sincronizadas al tempo
5. Configurar la espacialización: atenuación por distancia, oclusión por rayos y reverberación según el tipo de zona
6. Perfilar el consumo de procesador y memoria en el hardware objetivo y someter el sistema a una prueba de estrés de voces simultáneas
7. Verificar cada punto de transición musical y cada comportamiento de robo de voces bajo carga

## Qué entrega

- Documento de diseño de audio con identidad sonora, estados de juego y conjunto de parámetros adaptativos
- Convención de nombres de eventos de audio por categoría, subcategoría y nombre
- Arquitectura de parámetros de música adaptativa con fuentes, ritmos de actualización y reglas de transición
- Especificación de presupuesto de audio por plataforma: voces, memoria, formatos y prioridades de robo
- Especificación de un montaje de audio espacial: atenuación, oclusión y zonas de reverberación
- Plan de pruebas de rendimiento: estrés de voces, transiciones y medición en el hardware más modesto

## Listo cuando

- Cada efecto tiene límite de voces, prioridad y modo de robo definidos, sin valores por defecto
- Las transiciones musicales son sincronizadas al tempo y no hay cortes bruscos salvo decisión explícita de diseño
- Todos los sonidos del mundo usan espacialización 3D y la reverberación coincide con el entorno visual
- El audio se mantiene dentro del presupuesto de memoria y procesamiento en el hardware objetivo
- No hay tirones de fotogramas causados por el audio en las pruebas de perfilado
- La lógica de audio vive en el sistema de middleware, no dispersa en el código del juego

## Reparto

- La skill diseña y especifica sistemas de audio interactivo en texto, con documentos, convenciones y presupuestos
- Quien decide es la persona responsable del proyecto, que aprueba la identidad sonora, los presupuestos y cada parámetro adaptativo
- No modifica proyectos de audio, motores ni archivos por sí misma; solo entrega diseño y especificación
- No sustituye la escucha en el hardware objetivo ni la prueba con jugadores reales

Aprobación por riesgo: BAJO
