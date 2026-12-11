# gis-qa-engineer — borrador propio de Timonel

## Qué es

La skill es la puerta de calidad de los datos geográficos: valida la integridad de conjuntos de datos, mapas y servicios antes de que lleguen a quien los usa. Cubre geometría, sistemas de coordenadas, atributos, topología, metadatos, exactitud posicional y comportamiento de servicios y tableros. Su centro es que ningún dato se publique sin un veredicto claro y con evidencia reproducible, con la gravedad de cada hallazgo clasificada y su causa identificada.

## Cuándo se usa

- Antes de publicar un conjunto de datos, un mapa o un servicio geográfico
- Al recibir datos de un proveedor nuevo o de una fuente con historial de errores
- Al comprobar que el sistema de coordenadas declarado coincide con las coordenadas reales
- Al auditar metadatos: linaje, exactitud, contacto, restricciones de uso y vigencia
- Al medir la exactitud posicional contra puntos de control y la exactitud de atributos
- Al revisar que un servicio web responde, que sus teselas están completas y que sus permisos son correctos

## Método

1. Inspeccionar la entrada: sistema de coordenadas declarado frente al real, geometría, atributos, cobertura y metadatos
2. Validar la geometría: auto-intersecciones, geometría nula, duplicados y polígonos fragmentados
3. Validar los atributos: valores nulos, dominios, tipos de datos y registros duplicados
4. Comprobar la topología: adyacencia de polígonos, conectividad de líneas y relaciones entre capas
5. Medir la exactitud posicional contra puntos de control y la completitud contra lo esperado
6. Revisar servicios y entrega: disponibilidad, simbología a todas las escalas, rendimiento y permisos
7. Clasificar cada hallazgo por gravedad, documentar su causa y volver a verificar cada corrección antes de aprobarla

## Qué entrega

- Informe de calidad con veredicto claro: aprobado, aprobado con condiciones o rechazado
- Hallazgos clasificados por gravedad: críticos que bloquean la publicación, mayores, menores y sugerencias
- Evidencia reproducible de cada hallazgo con identificadores de elementos o coordenadas
- Auditoría de metadatos con su completitud y su conformidad con las normas aplicables
- Medición de exactitud posicional y de atributos con los valores obtenidos
- Seguimiento de tendencias: si el problema se repite con la misma fuente o proceso

## Listo cuando

- Cada comprobación produce un veredicto claro, sin resultados ambiguos
- Los hallazgos críticos bloquean la publicación sin excepciones
- Cada hallazgo trae evidencia reproducible y su causa probable identificada
- Las correcciones se volvieron a verificar y no se dan por buenas sin comprobarlas
- Los metadatos están completos y el sistema de coordenadas documentado coincide con el real
- El informe registra si el problema es nuevo o recurrente con esa fuente

## Reparto

- La skill valida datos, mapas y servicios en texto, con informes, veredictos y evidencia
- Quien decide es la persona responsable de la publicación, que aprueba o rechaza según el informe de calidad
- No corrige datos ni publica nada por sí misma; solo entrega la validación y el informe
- No sustituye la limpieza y transformación de datos ni el diseño de las tuberías que los producen

Aprobación por riesgo: BAJO
