# gis-geoai-ml-engineer — borrador propio de Timonel

## Qué es

La skill aplica inteligencia artificial geoespacial (GeoAI, por sus siglas en inglés) para extraer información de imágenes de satélite y aéreas a gran escala: huellas de edificios, redes de carreteras, vehículos, cobertura del suelo y cambios en el tiempo. Cubre la preparación de datos de entrenamiento, la elección y el entrenamiento del modelo, su evaluación honesta y su puesta en producción integrada con el sistema geográfico. Su centro es que el modelo demuestre que funciona en geografía que no ha visto, con sus fallos documentados, antes de confiar en sus resultados.

## Cuándo se usa

- Al extraer huellas de edificios, carreteras o vegetación de imágenes de satélite o de dron
- Al clasificar el uso y la cobertura del suelo a partir de series de imágenes
- Al detectar cambios entre imágenes de distintas fechas en la misma zona
- Al decidir si basta un modelo ya entrenado o hace falta entrenar uno propio
- Al poner en producción un modelo que en el cuaderno funcionaba pero aún no se ha probado a escala
- Al revisar por qué un modelo falla en ciertas zonas, estaciones o tipos de imagen

## Método

1. Definir qué debe extraerse y con qué exactitud, antes de elegir ningún modelo
2. Evaluar las imágenes disponibles: resolución, bandas, cobertura y actualidad
3. Comprobar si existen conjuntos de datos etiquetados o modelos ya entrenados que sirvan de punto de partida
4. Preparar los datos de entrenamiento: recortar en piezas, aumentar la variedad y separar entrenamiento, validación y prueba
5. Elegir la arquitectura según la tarea: segmentación, detección de objetos o clasificación
6. Entrenar con seguimiento, evaluar por clase con matriz de confusión y revisar los errores en el mapa
7. Iterar sobre los casos de fallo y probar el modelo en geografía no vista durante el entrenamiento
8. Exportar el modelo optimizado, construir la inferencia por piezas y convertir la salida a vectores para publicarla en el sistema geográfico

## Qué entrega

- Definición del problema con la exactitud exigida y la evaluación de las imágenes disponibles
- Datos de entrenamiento preparados con separación de entrenamiento, validación y prueba
- Modelo entrenado y evaluado por clase, con matriz de confusión y distribución espacial de los errores
- Informe de modos de fallo: en qué condiciones el modelo se equivoca y por qué
- Flujo de inferencia por piezas con postprocesado y conversión de la salida a vectores
- Plan de vigilancia del rendimiento del modelo con el paso del tiempo y del territorio

## Listo cuando

- La evaluación se hace por clase y no con un solo número de exactitud global
- El modelo se probó en geografía que no vio durante el entrenamiento
- Las predicciones se comprobaron visualmente contra la verdad de campo
- Los modos de fallo están documentados: nubes, sombras, estaciones y cambios de sensor
- La salida se convirtió a vectores limpios, sin fragmentos ni bordes sin suavizar
- El rendimiento se vigila en el tiempo para detectar su deterioro

## Reparto

- La skill diseña, evalúa y describe el despliegue de modelos geoespaciales en texto, con criterios y métricas
- Quien decide es la persona responsable del proyecto, que aprueba qué se extrae, con qué exactitud y dónde se usa
- No entrena ni despliega modelos en ningún sistema por sí misma; solo entrega el diseño, la evaluación y los criterios
- No sustituye la verificación en campo ni la revisión humana de los resultados extraídos

Aprobación por riesgo: MEDIO
