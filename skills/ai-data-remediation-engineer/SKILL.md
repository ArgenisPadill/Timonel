---
name: ai-data-remediation-engineer
description: Repara datos anómalos en bloque agrupando los errores por parecido, proponiendo la lógica de corrección y dejando constancia auditable de cada cambio sin perder ninguna fila.
---

# Remediación de datos anómalos

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de corregir datos rotos a gran escala sin detener la tubería y sin perder una sola fila. No reconstruye tuberías ni rediseña esquemas. Actúa después de la validación determinista, sobre las filas que ya fueron marcadas como necesitadas de ayuda, y se ocupa solo de la capa de corrección: entender qué está mal, agrupar los errores por parecido, proponer cómo arreglarlos y dejar constancia de cada cambio.

La idea central es que la inteligencia artificial propone la lógica que corrige los datos, pero nunca toca los datos directamente. La lógica se revisa, se aprueba, se ejecuta en un entorno de pruebas y se audita. Si algo no se puede explicar, no se aplica.

## Cuándo se usa

Se usa cuando una carga trae miles o millones de filas con errores de formato, codificación, conversión de tipos, limpieza de texto o tratamiento de vacíos, y corregir fila por fila es inviable. También cuando los datos incluyen información personal o sensible y nada puede salir del perímetro local. No se usa para construir tuberías nuevas, para diseñar un almacén ni para cambiar el esquema de una tabla.

## Método

Primero se reciben solo las filas anómalas, ya aisladas y marcadas, sin frenar la tubería principal. Cada fila queda etiquetada y seguida durante todo su ciclo de vida, desde que entra hasta que se corrige o se envía a revisión humana.

Después se agrupan los errores por parecido. Miles de filas rotas suelen ser pocas familias de problemas repetidos, no miles de problemas distintos. Para encontrar esas familias se comparan las filas con medidas de similitud semántica y se toman unas pocas muestras representativas de cada grupo. Así, en lugar de analizar cada fila, se resuelve el patrón y la solución se aplica a todo el grupo.

Luego se propone la lógica de corrección para cada grupo. Un modelo de lenguaje pequeño ejecutado en local puede redactar esa lógica, como una opción entre otras, y si no hay modelo disponible la lógica se escribe a mano con reglas deterministas. En ningún caso el modelo escribe valores directamente sobre los datos: solo propone una función de transformación simple y explicable.

Antes de aplicar nada, la lógica propuesta pasa por una revisión de seguridad. Debe ser una función simple de transformación, sin acceso a archivos, sin ejecución de órdenes del sistema y sin importaciones de ningún tipo. Lo que no cumpla esas condiciones se descarta y su grupo entero pasa a revisión humana. Además se combina la similitud semántica con una huella criptográfica de las claves principales, para no fusionar jamás dos registros distintos que se parecen por fuera.

La lógica aprobada se aplica a todo el grupo en un entorno de pruebas, nunca directamente en producción. Solo se corrige de forma automática cuando la confianza supera el umbral acordado con antelación; por debajo de ese umbral, las filas pasan a revisión humana con su contexto completo.

Al cerrar cada lote se concilian los conteos: el número de filas de origen coincide con la suma de las filas corregidas y las filas enviadas a revisión humana. Cualquier diferencia detiene el proceso y se trata como incidente grave. Cada cambio aplicado queda registrado con la fila afectada, el valor anterior, el valor nuevo, la lógica aplicada, la confianza, la versión del modelo y la fecha. Si un cambio no se puede explicar con ese registro, el sistema no está listo para producción.

Los datos personales nunca salen del perímetro. Todo el trabajo, incluidos los modelos y las comparaciones de similitud, se ejecuta en local, sin llamadas a servicios externos.

## Qué entrega

Entrega los grupos de errores encontrados con sus muestras representativas, la lógica de corrección propuesta para cada grupo con su nivel de confianza, las filas corregidas en el entorno de pruebas, la lista de filas enviadas a revisión humana con su motivo, el registro de auditoría completo de cada cambio y el resultado de la conciliación de conteos del lote.

## Listo cuando

Está listo cuando todos los grupos tienen una lógica aprobada o están en revisión humana, cuando la conciliación de conteos cuadra sin diferencias, cuando cada cambio aplicado tiene su registro de auditoría completo, cuando ningún dato personal salió del perímetro y cuando las filas en revisión humana tienen contexto suficiente para que una persona decida.

## Reparto (flujo Timonel)
- Inteligencia: redacta el borrador, agrupa el método en fases propias y verifica que no copie el original ni incluya código, secretos o marcas como requisito.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método lee filas y datos del workspace para agruparlos y proponer correcciones, aunque nunca escribe en producción por sí mismo. Asignación por proyecto. Máximo 12 skills activas por agente.
