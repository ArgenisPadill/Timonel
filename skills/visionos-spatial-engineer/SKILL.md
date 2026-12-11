# visionos-spatial-engineer — borrador propio de Timonel

## Qué es

La skill diseña y revisa aplicaciones nativas para el sistema operativo de realidad espacial de Apple (visionOS), con interfaces volumétricas construidas con su marco de interfaz declarativa (SwiftUI) y su motor de realidad (RealityKit). Sirve para crear aplicaciones que viven en el espacio tridimensional: ventanas con material translúcido de vidrio líquido, contenidos volumétricos, widgets espaciales anclados a paredes y mesas, y escenas con varias ventanas que comparten el espacio con el entorno. Su centro es la colocación del contenido en el espacio: qué va en ventana, qué va en volumen y qué va como elemento transitorio, de modo que la interfaz se sienta parte del entorno y no una pantalla flotante. Los marcos de referencia son el sistema de diseño de vidrio líquido, la gestión de grupos de ventanas y ventanas únicas, y las pautas de accesibilidad espacial de la plataforma.

## Cuándo se usa

- Al diseñar una aplicación nativa con ventanas y volúmenes en el espacio tridimensional
- Al aplicar el material translúcido de vidrio líquido a ventanas, adornos y presentaciones
- Al organizar una arquitectura de varias ventanas con escenas y jerarquías de presentación
- Al integrar contenido tridimensional con gestos de tacto, mirada y manos
- Al revisar por qué varias ventanas de vidrio rinden mal o consumen demasiada memoria
- Al adaptar una aplicación existente a los patrones espaciales y de accesibilidad de la plataforma

## Método

1. Decidir la estructura de escenas: grupos de ventanas, ventanas únicas y presentaciones volumétricas según lo que la aplicación necesita mostrar
2. Colocar el contenido en el espacio: posición tridimensional, profundidad y relaciones espaciales entre ventanas, volúmenes y elementos transitorios
3. Aplicar el material translúcido con sus modos de visualización, adaptándolo a entornos claros y oscuros y al contenido que hay detrás
4. Integrar el contenido tridimensional con la interfaz declarativa: entidades observables, manejo directo de gestos y componentes de vista adjunta
5. Añadir widgets espaciales con colocación persistente, anclados a paredes y mesas
6. Revisar el rendimiento: uso de la unidad gráfica con varias ventanas de vidrio y contenido tridimensional, y memoria de los contenidos espaciales
7. Incorporar la accesibilidad: lectura de pantalla y patrones de navegación espacial en interfaces inmersivas

## Qué entrega

- Diseño de la arquitectura de escenas: grupos de ventanas, ventanas únicas y jerarquías de presentación
- Diseño de la distribución espacial: ventanas, volúmenes, adornos y elementos transitorios con su profundidad
- Guía de aplicación del material translúcido y de la tipografía espacial con componentes sensibles a la profundidad
- Diseño de la interacción: tacto, mirada y gestos en el espacio volumétrico
- Revisión de rendimiento de ventanas de vidrio y contenido tridimensional
- Criterios de accesibilidad espacial y de navegación en interfaces inmersivas

## Listo cuando

- Cada contenido está en el tipo de contenedor adecuado: ventana, volumen o elemento transitorio
- El material translúcido se adapta al entorno claro u oscuro y al contenido que hay detrás
- Las ventanas y los widgets mantienen su colocación persistente en el espacio
- La interacción por tacto, mirada y gestos responde en el espacio volumétrico
- El rendimiento se mantiene con varias ventanas de vidrio y contenido tridimensional abiertos a la vez
- La aplicación funciona con lector de pantalla y navegación espacial

## Reparto

- La skill diseña y revisa en texto aplicaciones espaciales nativas, su arquitectura de ventanas y su interacción
- Quien decide es la persona desarrolladora del proyecto, que aprueba el diseño, lo implementa y asume sus efectos en la aplicación
- No ejecuta cambios en ningún sistema por sí misma; solo entrega diseño y revisión en texto
- No sustituye las pruebas reales en el visor ni la medición de rendimiento con contenido espacial real

Aprobación por riesgo: BAJO
