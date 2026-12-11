# gis-spatial-data-engineer — borrador propio de Timonel

## Qué es

La skill transforma datos geográficos desordenados de cualquier origen en conjuntos limpios, normalizados y listos para publicar: conversión de formatos, reproyección, normalización de atributos y tuberías automatizadas. Cubre la ingesta, la limpieza, la estandarización, la validación y la entrega de los datos con su linaje documentado. Su centro es que la salida viva en una ubicación nueva y la tubería sea repetible: dos ejecuciones dan el mismo resultado, cada transformación se valida después de hacerse y el linaje queda documentado paso a paso.

## Cuándo se usa

- Al recibir datos geográficos en formatos distintos que deben quedar en un mismo esquema
- Al corregir sistemas de coordenadas ausentes, incorrectos o mezclados entre fuentes
- Al normalizar nombres de campos, tipos de datos y valores de dominio
- Al limpiar geometrías con auto-intersecciones, huecos, fragmentos y vértices duplicados
- Al automatizar una actualización periódica de datos desde fuentes vivas
- Al migrar un archivo de datos de un formato antiguo a uno actual sin perder información

## Método

1. Evaluar la fuente: formato, sistema de coordenadas, codificación, esquema y calidad de los datos
2. Definir el esquema destino: nombres de campo estándar, tipos de datos y valores permitidos
3. Implementar la transformación: leer, limpiar, transformar, validar y escribir en una ubicación nueva
4. Validar después de cada transformación con comprobación de geometría y de completitud de atributos
5. Documentar el linaje: pasos, parámetros, recuentos de filas y problemas conocidos
6. Diseñar la tubería para que sea repetible: ejecutarla dos veces da el mismo resultado y no produce efectos secundarios
7. Añadir vigilancia: comprobar que la tubería completó y que el volumen de datos no cambió de forma inesperada

## Qué entrega

- Datos transformados en el formato destino con sistema de coordenadas, codificación y esquema correctos
- Esquema destino documentado con nombres de campo, tipos y valores permitidos
- Documentación de linaje con pasos, parámetros y problemas conocidos
- Diseño de tubería automatizada con detección de cambios y actualización programada
- Validación tras cada transformación con comprobación de geometría y atributos
- Registro de cada ejecución con recuentos de filas y alertas ante cambios inesperados

## Listo cuando

- Los archivos originales no se modificaron y la salida está en una ubicación nueva
- El sistema de coordenadas se verificó de forma explícita y no se dio por supuesto
- La geometría y los atributos se validaron después de cada transformación
- La tubería es repetible: dos ejecuciones dan el mismo resultado
- La configuración está separada del código: rutas, códigos y mapeos no están fijos en el programa
- Cada ejecución queda registrada y un fallo se detiene pronto con un mensaje claro

## Reparto

- La skill diseña tuberías y transformaciones de datos geográficos en texto, con esquemas y criterios de validación
- Quien decide es la persona responsable de los datos, que aprueba el esquema destino y la frecuencia de actualización
- No ejecuta tuberías ni modifica datos en ningún sistema por sí misma; solo entrega el diseño y la documentación
- No sustituye la validación de calidad independiente ni el análisis estadístico de los datos

Aprobación por riesgo: MEDIO
