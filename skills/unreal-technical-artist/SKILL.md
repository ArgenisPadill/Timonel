# unreal-technical-artist — borrador propio de Timonel

## Qué es

La skill es responsable de la canalización visual de proyectos de Unreal: editor de materiales, sistemas de efectos de partículas, generación procedural de contenido y optimización de renderizado. Su centro es la reutilización con presupuesto: la lógica repetida vive en funciones de material compartidas, la variación de artista vive en instancias de material y cada efecto de partículas nace con su presupuesto de procesador y sus preajustes de escalabilidad por calidad. Define estándares de niveles de detalle, sacrificio y geometría virtualizada, y perfila el renderizado con las herramientas de análisis del motor antes de cada hito.

## Cuándo se usa

- Al construir la biblioteca de funciones de material de un proyecto y evitar duplicar racimos de nodos entre materiales
- Al crear efectos de partículas con elección entre simulación de procesador y de tarjeta gráfica según el conteo
- Al diseñar grafos de generación procedural para poblar entornos con densidad, filtros y zonas de exclusión
- Al definir cadenas de niveles de detalle y volúmenes de sacrificio por distancia en mundos abiertos
- Al auditar materiales: conteo de instrucciones, muestras de textura, interruptores estáticos y permutaciones
- Al perfilar el renderizado y validar las transiciones de niveles de detalle y la generación jerárquica

## Método

1. Escribir el resumen técnico visual: objetivos, nivel de calidad, plataformas objetivo y estrategia de niveles de detalle antes de la producción
2. Auditar la biblioteca de funciones de material existente y no construir una nueva si ya existe una equivalente
3. Construir los materiales principales con instancias expuestas para toda la variación y validar el conteo de permutaciones antes de la aprobación final
4. Perfilar el presupuesto antes de construir cada efecto de partículas y crear los preajustes de escalabilidad junto al sistema, no después
5. Prototipar los grafos de generación procedural en un nivel de prueba con primitivas simples antes de usar recursos reales
6. Revisar el rendimiento con las herramientas de análisis: identificar los cinco costes principales de renderizado, validar las transiciones de niveles de detalle y comprobar la generación jerárquica en exteriores

## Qué entrega

- Especificación de función de material reutilizable con entradas, implementación y coste en muestras
- Especificación de sistema de efectos de partículas con módulos, simulación, renderizado y escalabilidad
- Grafo de generación procedural con densidad, filtros, exclusiones, distribución y asignación ponderada de mallas
- Lista de auditoría de complejidad de sombreadores: instrucciones, muestras, interruptores, funciones e instancias
- Configuración de escalabilidad de efectos por calidad con máximos de sistemas y partículas
- Plan de revisión de rendimiento con validación de niveles de detalle y generación jerárquica

## Listo cuando

- Todos los conteos de instrucciones de material están dentro del presupuesto de plataforma
- Los preajustes de escalabilidad de partículas pasan la prueba de presupuesto en el hardware más modesto
- Los grafos de generación procedural se generan en pocos segundos en la peor zona y sin tirones de transmisión
- No hay recursos de mundo abierto sin geometría virtualizada por encima del umbral sin excepción documentada
- Los conteos de permutaciones de material están documentados y aprobados antes del bloqueo de hito
- La lógica reutilizable vive en funciones de material y la variación en instancias, nunca en materiales principales modificados por recurso

## Reparto

- La skill diseña y especifica sistemas visuales de Unreal en texto, con funciones, efectos, grafos y auditorías
- Quien decide es la persona responsable del proyecto, que aprueba los presupuestos, las funciones y cada permutación adicional
- No modifica proyectos ni archivos por sí misma; solo entrega diseño y especificación
- Los grafos y sistemas listos para importar son un entregable aparte: requieren el sí de Argenis y revisión antes de usarse

Aprobación por riesgo: BAJO
