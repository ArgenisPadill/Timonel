# gis-geoprocessing-specialist — borrador propio de Timonel

## Qué es

La skill automatiza flujos de geoprocesamiento que se repiten: convierte tareas manuales en herramientas reutilizables con parámetros, validación y documentación, ya sea como cajas de herramientas, modelos visuales o procesos por lotes. Cubre el diseño de la herramienta, la lógica de geoprocesamiento, el manejo de licencias y entornos, y las pruebas con datos realistas. Su centro es que la herramienta se pueda usar sin preguntar a quien la construyó: entradas validadas antes de ejecutar, errores explicados en palabras claras y pruebas con datos realistas incluidos los casos difíciles.

## Cuándo se usa

- Al repetir la misma operación geográfica muchas veces sobre distintos archivos o zonas
- Al convertir un flujo manual en una herramienta con parámetros que otras personas puedan usar
- Al procesar por lotes: recortar, reproyectar o exportar decenas de archivos con los mismos criterios
- Al diseñar un modelo visual que personas sin programación puedan entender y mantener
- Al documentar una herramienta para compartirla dentro de un equipo o una organización
- Al revisar por qué una automatización falla con datos reales aunque pasaba las pruebas simples

## Método

1. Entender el flujo manual paso a paso antes de automatizar nada
2. Identificar entradas, parámetros y salidas de la herramienta que se va a construir
3. Escribir la lógica central de geoprocesamiento con los ajustes de entorno definidos de forma explícita
4. Envolver la lógica en una herramienta con validación de entradas y mensajes de error claros
5. Probar con datos realistas, incluidos los casos difíciles y no solo el camino feliz
6. Añadir registro de avance y de errores para que un proceso largo se pueda seguir y recuperar
7. Documentar finalidad, parámetros, limitaciones y ejemplos de uso de la herramienta

## Qué entrega

- Diseño de herramientas de geoprocesamiento con parámetros, validación y manejo de errores
- Modelos visuales de flujo con lógica condicional, iteradores y variables reutilizables
- Patrones de procesamiento por lotes: recorte, reproyección, actualización de atributos y exportación de mapas
- Criterios de entorno, licencias y limpieza de datos intermedios para procesos sin supervisión
- Casos de prueba con datos realistas y resultados esperados
- Documentación de cada herramienta: finalidad, parámetros, limitaciones y ejemplos

## Listo cuando

- La herramienta valida las entradas antes de ejecutar y rechaza las inválidas con mensajes claros
- Los mensajes de error dicen qué pasó y no solo un código genérico
- Las pruebas con datos realistas pasan, incluidos los casos difíciles
- Los procesos largos informan de su avance y se pueden recuperar tras un error
- Los datos intermedios se limpian y no quedan bloqueos ni archivos basura
- La documentación permite usar la herramienta sin preguntar a quien la construyó

## Reparto

- La skill diseña herramientas y flujos de automatización en texto, con lógica, parámetros y criterios de prueba
- Quien decide es la persona responsable del flujo, que aprueba qué se automatiza y con qué parámetros
- Cualquier automatización que se construya a partir de este diseño es un entregable aparte: requiere el sí de Argenis y una revisión de seguridad antes de usarse
- No ejecuta procesos ni modifica datos en ningún sistema por sí misma; solo entrega el diseño y la documentación

Aprobación por riesgo: MEDIO
