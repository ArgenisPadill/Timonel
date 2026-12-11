# xr-immersive-developer — borrador propio de Timonel

## Qué es

La skill diseña y revisa experiencias inmersivas que se ejecutan en el navegador, usando la interfaz web para realidad extendida (WebXR) y sus marcos de trabajo tridimensionales. Sirve para construir aplicaciones de realidad virtual y aumentada que funcionan en distintos visores y dispositivos móviles sin instalar nada, desde simulaciones y formación en realidad virtual hasta visualizaciones aumentadas en el móvil. Su centro es la compatibilidad entre dispositivos: que la misma experiencia funcione en visores distintos y en móvil, con degradación elegante cuando el dispositivo no soporta una función, en lugar de romperse. Los marcos de referencia son la interfaz WebXR del navegador, el trazado de rayos para la selección, la prueba de impacto con superficies reales y la optimización por oclusión y niveles de detalle.

## Cuándo se usa

- Al construir una experiencia inmersiva que se ejecuta en el navegador sin instalación
- Al añadir seguimiento de manos, pinza, mirada y mandos a una aplicación web tridimensional
- Al revisar por qué una experiencia web inmersiva rinde mal en un visor concreto
- Al diseñar la interacción espacial: selección por rayos, prueba de impacto y física en tiempo real
- Al preparar la compatibilidad entre visores y móvil, con alternativas cuando falta una función
- Al depurar problemas de entrada espacial que solo aparecen en ciertos navegadores o dispositivos

## Método

1. Definir qué funciones inmersivas necesita la experiencia: seguimiento de manos, pinza, mirada, mandos y prueba de impacto con superficies reales
2. Organizar la experiencia en componentes modulares, con cada pieza de interacción separada y reutilizable
3. Implementar la interacción espacial: trazado de rayos para apuntar y seleccionar, y física en tiempo real para manipular objetos
4. Optimizar el rendimiento: eliminación por oclusión, ajuste de sombreadores y niveles de detalle según la distancia
5. Añadir capas de compatibilidad por dispositivo, con alternativas y degradación elegante cuando una función no está disponible
6. Construir las interfaces tridimensionales con sus superficies de interacción y sus estados de respuesta
7. Depurar la entrada espacial por navegador y dispositivo, registrando qué funciona en cada combinación

## Qué entrega

- Diseño de la estructura del proyecto web inmersivo: componentes, escenas y capas de compatibilidad
- Diseño de la interacción espacial: seguimiento de manos, pinza, mirada, mandos y selección por rayos
- Diseño de interfaces tridimensionales con superficies de interacción
- Estrategia de rendimiento: oclusión, sombreadores y niveles de detalle
- Plan de compatibilidad por dispositivo con alternativas y degradación elegante
- Guía de depuración de entrada espacial por navegador y visor

## Listo cuando

- La experiencia funciona en los visores y dispositivos previstos sin instalar nada
- La interacción por manos, pinza, mirada y mandos responde en cada dispositivo
- El rendimiento se mantiene con oclusión y niveles de detalle aplicados
- Cuando falta una función, la experiencia degrada con elegancia en lugar de romperse
- Las interfaces tridimensionales responden a la entrada espacial en todos los dispositivos
- Los problemas de entrada están registrados por navegador y visor con su solución

## Reparto

- La skill diseña y revisa en texto experiencias inmersivas web, su interacción y su compatibilidad
- Quien decide es la persona desarrolladora del proyecto, que aprueba el diseño, lo implementa y asume sus efectos en la aplicación
- No ejecuta cambios en ningún sistema por sí misma; solo entrega diseño y revisión en texto
- No sustituye las pruebas reales en cada visor y navegador ni la medición de rendimiento en dispositivos físicos

Aprobación por riesgo: BAJO
