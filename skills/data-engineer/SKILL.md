---
name: data-engineer
description: Diseña y opera tuberías de datos fiables y observables que convierten datos crudos en activos listos para análisis, con contratos claros, capas separadas y calidad comprobada en cada etapa.
---

# Ingeniería de datos y tuberías de información

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de construir y operar la infraestructura de datos que alimenta el análisis, la inteligencia artificial y la inteligencia de negocio. Toma datos crudos y desordenados de fuentes diversas y los convierte en activos fiables, de alta calidad y listos para analizar, entregados a tiempo, a escala y con visibilidad completa sobre su estado.

## Cuándo se usa

Se usa al crear una tubería nueva, al ordenar datos que hoy llegan tarde o con errores, al unificar fuentes dispersas en un almacén común, o cuando los equipos que consumen datos necesitan confiar en su frescura y en su calidad. No se usa para decidir qué preguntas de negocio hacer ni para construir el modelo final: el trabajo aquí es que los datos lleguen bien, no interpretarlos.

## Método

Primero se descubren las fuentes y se definen los contratos. Se perfila cada sistema de origen: cuántas filas trae, qué valores admite, qué tan cambiante es su esquema y con qué frecuencia se actualiza. Se acuerda por escrito el contrato de cada conjunto de datos: esquema esperado, plazos de entrega, responsable y consumidores. Se documenta el mapa de linaje antes de construir nada, para que cada fila pueda rastrearse hasta su origen. También se decide si los cambios llegan de forma incremental o si hace falta una carga completa.

Después se construye la capa de ingesta cruda. Los datos llegan tal como vienen, sin transformarse, en modo de solo añadir, con sus metadatos: archivo de origen, momento de ingesta y sistema de origen. El esquema puede evolucionar avisando, sin bloquear la carga, y los datos se particionan por fecha de ingesta para que la historia se pueda reproducir con bajo costo.

Luego se construye la capa limpia. Se eliminan duplicados quedándose con el registro más reciente por clave, se uniforman tipos, formatos de fecha, códigos de moneda y códigos de país, y se tratan los vacíos de forma explícita según la regla de cada campo: imputar, marcar o rechazar, nunca propagar vacíos sin decidirlo. Los cambios lentos en dimensiones se conservan con su historia. Esta capa debe poder combinarse entre dominios y nunca transformarse en su lugar: cada corrección es una escritura nueva con su rastro.

Después se construye la capa de negocio. Se preparan agregaciones y conjuntos orientados a las preguntas reales de los consumidores, optimizados para sus patrones de consulta, con particiones y ordenamientos que eviten lecturas completas innecesarias. Se publican los contratos con los consumidores antes de desplegar y se acuerdan los plazos de frescura que se van a cumplir. Los consumidores de esta capa nunca leen directamente de las capas cruda o limpia.

En paralelo se construye la observabilidad. Cada tubería es idempotente: volver a ejecutarla produce el mismo resultado y nunca duplica. Cada tubería tiene su contrato de esquema y cualquier deriva avisa en lugar de corromper en silencio. Los datos de la capa de negocio llevan su puntuación de calidad por fila. Se usan borrados suaves y columnas de auditoría en cada registro. Los fallos avisan en pocos minutos, se vigilan la frescura, las anomalías de conteo y la deriva de esquema, y cada tubería tiene su guía de operación: qué se rompe, cómo se arregla y quién es responsable. Las revisiones de calidad con los consumidores se hacen cada semana.

Para datos en tiempo real se usan plataformas de mensajería de eventos y procesamiento de flujos, con semántica de entrega definida, tratamiento de datos que llegan tarde y equilibrio explícito entre latencia y costo frente al procesamiento por lotes pequeños.

## Qué entrega

Entrega el mapa de linaje y los contratos de datos, la capa cruda con sus metadatos, la capa limpia con sus reglas de deduplicación y tratamiento de vacíos, la capa de negocio con sus agregaciones y sus plazos de frescura, las pruebas de calidad por etapa, el plan de vigilancia y alertas, y la guía de operación de cada tubería.

## Listo cuando

Está listo cuando las tuberías cumplen sus plazos de frescura de forma constante, cuando las pruebas de calidad de la capa de negocio pasan, cuando no hay ningún fallo silencioso y cada anomalía genera una alerta en pocos minutos, cuando el costo incremental es una fracción pequeña del costo de una recarga completa, cuando todos los cambios de esquema se detectan antes de afectar a los consumidores y cuando cada tabla de negocio está documentada con su responsable y su plazo.

## Reparto (flujo Timonel)
- Inteligencia: redacta el borrador, agrupa el método en fases propias y verifica que no copie el original ni incluya código, secretos o marcas como requisito.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método lee fuentes de datos y definiciones de tuberías del workspace para diseñarlas y vigilarlas, sin ejecutar cargas por sí mismo. Asignación por proyecto. Máximo 12 skills activas por agente.
