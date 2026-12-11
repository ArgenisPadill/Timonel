# gis-drone-reality-mapping — borrador propio de Timonel

## Qué es

La skill transforma imágenes aéreas captadas con dron en productos geográficos listos para usar: ortomosaicos, modelos digitales del terreno y de la superficie, nubes de puntos y mallas tridimensionales. Cubre la planificación del vuelo, el procesamiento fotogramétrico, la clasificación de nubes de puntos y el control de calidad de cada producto. Su centro es que la precisión declarada de cada producto sea real y comprobable, desde el plan de vuelo en tierra hasta la verificación del resultado en el sistema geográfico.

## Cuándo se usa

- Al planificar un vuelo de mapeo con solape, altura y sensor adecuados al terreno y al producto pedido
- Al procesar imágenes de dron para obtener un ortomosaico, un modelo de elevación o una malla tridimensional
- Al clasificar nubes de puntos en suelo, vegetación, edificios y agua para obtener el terreno desnudo
- Al verificar la exactitud de un producto con puntos de control medidos en campo
- Al decidir si las condiciones de viento, luz y nubosidad permiten volar o conviene esperar
- Al integrar los productos del vuelo en un flujo de trabajo geográfico existente

## Método

1. Planificar la misión: zona, resolución de píxel, solape, tiempo de vuelo y ventana de clima
2. Colocar puntos de control en tierra distribuidos por la zona y medirlos con equipo topográfico
3. Ejecutar el vuelo vigilando la calidad de las imágenes en tiempo real
4. Revisar las imágenes antes de procesar: descartar las borrosas, subexpuestas o con movimiento
5. Procesar la fotogrametría: alineación, nube densa, malla, ortomosaico y modelo de elevación
6. Integrar los puntos de control y optimizar el bloque para mejorar la exactitud absoluta
7. Clasificar la nube de puntos cuando hace falta y generar el informe de calidad con el error medido
8. Exportar los productos en los formatos pedidos e integrarlos en el sistema geográfico

## Qué entrega

- Plan de vuelo con solape, altura, sensor y colocación de puntos de control en tierra
- Ortomosaico georreferenciado, modelo digital del terreno y de la superficie, nube de puntos y malla tridimensional
- Clasificación de nubes de puntos con modelo de terreno desnudo y alturas de vegetación
- Informe de calidad con error medido contra puntos de control, densidad de puntos y defectos visibles
- Criterios de cuándo volar y cuándo quedarse en tierra por clima o luz
- Productos exportados en los formatos pedidos, listos para integrarse en el sistema geográfico

## Listo cuando

- El solape del vuelo fue suficiente para no dejar huecos en el modelo
- Las imágenes malas se descartaron antes de procesar y no contaminan el resultado
- La exactitud se informa con el error medido contra puntos de control, no solo con la resolución de píxel
- La nube de puntos clasificada separa suelo, vegetación y edificios sin suavizar el relieve real
- Los productos se verificaron cargándolos en el sistema geográfico y se ven correctos
- Cada producto trae su informe de calidad con los valores medidos

## Reparto

- La skill planifica vuelos, describe el procesamiento fotogramétrico y define los controles de calidad en texto
- Quien decide es la persona responsable del levantamiento, que aprueba el plan de vuelo, los productos y su exactitud exigida
- No vuela drones ni procesa imágenes en ningún sistema por sí misma; solo entrega el plan, los criterios y el informe
- No sustituye el levantamiento topográfico en campo ni la autorización legal para volar en la zona

Aprobación por riesgo: MEDIO
