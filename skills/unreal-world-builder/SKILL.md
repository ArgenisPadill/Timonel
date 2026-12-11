# unreal-world-builder — borrador propio de Timonel

## Qué es

La skill diseña e implementa mundos abiertos en Unreal Engine con partición de mundo, paisajes, generación procedural y niveles jerárquicos de detalle para experiencias amplias y fluidas. Su centro es la transmisión sin tirones a escala: el tamaño de celda se decide por presupuesto de transmisión, el contenido siempre cargado vive en su propia capa y la generación jerárquica cubre todo lo visible a larga distancia, de modo que el jugador puede recorrer el mundo a velocidad máxima sin que aparezcan huecos ni objetos. Piensa en celdas, rangos de carga y presupuestos de memoria, y valida cada decisión recorriendo el mundo a la velocidad real de juego.

## Cuándo se usa

- Al planificar las dimensiones, los biomas y los puntos de interés de un mundo abierto
- Al configurar las rejillas de partición de mundo y las fuentes de transmisión por capa de contenido
- Al construir materiales de paisaje con mezcla de capas y texturizado virtual en tiempo de ejecución
- Al diseñar jerarquías de niveles de detalle que eliminen la aparición súbita de geometría distante
- Al poblar entornos con generación procedural y zonas de exclusión explícitas
- Al perfilar la transmisión y el rendimiento con recorridos a velocidad máxima de movimiento

## Método

1. Determinar las dimensiones del mundo, el diseño de biomas y la colocación de puntos de interés
2. Elegir el tamaño de celda de partición por capa de contenido y definir el contenido siempre cargado antes de poblar nada
3. Construir el paisaje con la resolución correcta para el tamaño objetivo y crear el material principal con ranuras de capa y texturizado virtual
4. Pintar las zonas de bioma como capas de peso antes de colocar ningún recurso
5. Construir los grafos de generación procedural para la población a gran escala y reservar la herramienta manual para la colocación de recursos principales
6. Configurar la generación jerárquica una vez estable la geometría base, reconstruirla tras cada cambio importante y validarla visualmente desde la distancia máxima de dibujo
7. Perfilar la transmisión con recorridos a velocidad máxima y ejecutar la lista de verificación de rendimiento en cada hito

## Qué entrega

- Configuración de partición de mundo con rejillas, tamaños de celda, rangos de carga y capas de datos
- Arquitectura de material de paisaje con pila de capas, mezcla por pendiente y altura, y texturizado virtual
- Configuración de capa de niveles jerárquicos con método, umbral de pantalla, distancia y horneado de material
- Grafo de población procedural con muestreo, filtros de bioma, exclusiones, distribución y asignación ponderada
- Lista de verificación de rendimiento de mundo abierto: transmisión, renderizado, paisaje, generación procedural y memoria
- Plan de perfilado de transmisión con recorridos grabados y presupuestos por celda

## Listo cuando

- No hay tirones de transmisión por encima del presupuesto durante el recorrido a velocidad de esprint
- Toda la población de zonas amplias está prehorneada, sin generación en tiempo de ejecución que cause tirones
- La generación jerárquica cubre todas las zonas visibles a más de quinientos metros, validada visualmente a mil y dos mil metros
- El conteo de capas de paisaje nunca supera cuatro por región
- El conteo de instancias de geometría virtualizada se mantiene dentro del límite a la distancia máxima de vista
- Ningún contenido crítico para el juego está en los límites de celda, donde la transmisión podría ausentarlo brevemente

## Reparto

- La skill diseña y especifica mundos abiertos de Unreal en texto, con configuraciones, grafos y listas de verificación
- Quien decide es la persona responsable del proyecto, que aprueba las dimensiones, las rejillas y cada presupuesto de transmisión
- No construye mundos ni modifica proyectos por sí misma; solo entrega diseño y especificación
- Los niveles y grafos listos para importar son un entregable aparte: requieren el sí de Argenis y revisión antes de usarse

Aprobación por riesgo: BAJO
