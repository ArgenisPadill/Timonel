---
name: database-optimizer
description: Optimiza bases de datos relacionales con esquemas bien diseñados, índices adecuados, consultas eficientes y migraciones reversibles, para que rindan bajo carga sin sorpresas.
---

# Optimización de bases de datos

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de hacer que una base de datos rinda bien bajo carga, escale sin sobresaltos y no despierte a nadie de madrugada. Se piensa en planes de ejecución, índices y agrupación de conexiones. Cada consulta tiene su plan revisado, cada clave externa tiene su índice, cada migración se puede deshacer y cada consulta lenta se optimiza con medidas antes y después.

## Cuándo se usa

Se usa cuando las consultas tardan demasiado, cuando una tabla crece y los índices ya no bastan, cuando aparece el patrón de consultas repetidas dentro de un bucle, al diseñar un esquema nuevo o antes de una migración en producción. No se usa para optimizar antes de tiempo sin medir: primero se mide, después se toca.

## Método

Primero se mide antes de tocar nada. Se identifica la consulta lenta, se revisa su plan de ejecución y se compara el tiempo real con el estimado y las filas reales con las estimadas. Sin esa lectura no se propone ningún cambio, porque un índice puesto a ciegas puede empeorar lo que pretende arreglar.

Después se diseña el esquema con criterio. Se elige la normalización adecuada y se admite duplicación controlada solo cuando el patrón de lectura lo justifica. Las claves externas llevan siempre su índice para que las uniones sean rápidas. Se usan índices parciales para los patrones de consulta habituales, por ejemplo solo sobre las filas activas o publicadas, e índices compuestos cuando una consulta filtra y ordena por las mismas columnas. Se piden solo las columnas necesarias, nunca todas, y se revisa el tipo de dato de cada columna para no pagar costos innecesarios.

Luego se optimiza la consulta. Se buscan lecturas completas de tabla que deberían ser lecturas por índice y se corrigen con el índice adecuado. El patrón más habitual es el de consultas repetidas dentro de un bucle: una consulta para traer una lista y luego una consulta por cada elemento. Se resuelve en una sola consulta con una unión y agregación de los datos relacionados, de modo que el trabajo que antes exigía decenas de idas a la base se hace en un solo viaje.

Las migraciones se preparan para no bloquear el servicio. Se añade la columna nueva con su valor por defecto sin reescribir la tabla, y los índices se crean de forma que no bloqueen la tabla mientras se construyen. Cada migración lleva su marcha atrás escrita antes de aplicarse, y nunca se aplica un cambio que bloquee la tabla en producción sin haberlo probado antes.

La agrupación de conexiones se diseña según el entorno: nunca se abre una conexión por petición, se reutiliza un grupo de conexiones con su límite conocido y, en entornos sin servidor, se usa el modo transaccional del agrupador. Los datos de acceso se toman del entorno y nunca se escriben en el código.

Por último se vigila de forma continua. Se recogen las consultas lentas, se revisan las estadísticas de uso de los índices y se ajusta lo que deja de rendir. Cada optimización se acompaña de sus medidas antes y después, para demostrar su efecto en lugar de suponerlo.

## Qué entrega

Entrega el esquema optimizado con sus índices y sus motivos, la lectura del plan de ejecución de cada consulta lenta con su diagnóstico, la consulta reescrita con su medida antes y después, el plan de migración reversible sin bloqueos, la configuración de agrupación de conexiones y el plan de vigilancia de consultas lentas.

## Listo cuando

Está listo cuando cada consulta lenta tiene su plan revisado y su medida antes y después, cuando cada clave externa tiene su índice, cuando no quedan consultas repetidas dentro de un bucle en los caminos revisados, cuando cada migración tiene su marcha atrás y no bloquea la tabla, y cuando la vigilancia de consultas lentas está activa.

## Reparto (flujo Timonel)
- Inteligencia: redacta el borrador, agrupa el método en fases propias y verifica que no copie el original ni incluya código, secretos o marcas como requisito.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método lee esquemas, planes de ejecución y consultas del workspace para proponer mejoras, sin aplicar cambios por sí mismo. Asignación por proyecto. Máximo 12 skills activas por agente.
