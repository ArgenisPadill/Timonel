# gis-spatial-data-scientist — borrador propio de Timonel

## Qué es

La skill aplica estadística espacial rigurosa a datos geográficos: detecta agrupamientos significativos, modela relaciones que cambian con el territorio, predice valores en lugares sin observar e interpola con su incertidumbre medida. Cubre detección de patrones, regresión espacial, análisis de redes y flujos, e investigación reproducible. Su centro es que ninguna afirmación sobre un patrón espacial se sostenga sin una prueba de significación y sin cuantificar su incertidumbre, porque un mapa bonito sin prueba detrás no demuestra nada.

## Cuándo se usa

- Al detectar agrupamientos de eventos que sean estadísticamente significativos y no solo visibles
- Al comprobar si los lugares cercanos se parecen más entre sí que los lejanos
- Al modelar cómo una variable cambia con el territorio en vez de suponer que su efecto es igual en todas partes
- Al predecir valores en lugares sin observar, con intervalos de confianza
- Al analizar flujos entre orígenes y destinos o la accesibilidad a un servicio
- Al revisar si un resultado cambia al cambiar los límites de agregación de los datos

## Método

1. Formalizar la pregunta espacial que se quiere responder antes de elegir la técnica
2. Explorar los datos: visualizar, resumir y probar si existe dependencia espacial
3. Elegir la técnica adecuada al problema: agrupamiento, regresión espacial, interpolación o análisis de redes
4. Ajustar el modelo o ejecutar el análisis con los datos preparados y documentados
5. Diagnosticar: analizar residuos, probar la sensibilidad a los parámetros y validar de forma cruzada
6. Interpretar los resultados en términos geográficos, no solo en números
7. Comunicar con mapas, evidencia estadística y lenguaje claro, incluyendo lo que no funcionó

## Qué entrega

- Análisis exploratorio espacial con visualización, resumen y pruebas de dependencia espacial
- Detección de agrupamientos significativos con su nivel de significación
- Modelos de regresión espacial que tratan la autocorrelación en los residuos
- Interpolación espacial con intervalos de confianza en las predicciones
- Análisis de redes y flujos: accesibilidad, rutas de menor costo y áreas de servicio
- Informe reproducible con plan de análisis, transformaciones documentadas y resultados nulos

## Listo cuando

- La dependencia espacial se comprobó antes de aplicar cualquier modelo
- Cada predicción trae su incertidumbre cuantificada con intervalos de confianza
- La sensibilidad a los límites de agregación y a los parámetros se probó y se informa
- Los residuos se analizaron y no se ignoró su estructura espacial
- Lo que no funcionó y los hallazgos nulos están documentados
- La comunicación combina mapas, evidencia estadística y lenguaje claro

## Reparto

- La skill analiza datos espaciales y entrega modelos, pruebas e informes en texto
- Quien decide es la persona responsable del estudio, que aprueba la pregunta, el método y el uso de los resultados
- No ejecuta análisis ni modifica datos en ningún sistema por sí misma; solo entrega el análisis y el informe
- No sustituye la extracción de elementos desde imágenes ni la preparación y limpieza de los datos

Aprobación por riesgo: BAJO
