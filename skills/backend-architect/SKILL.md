---
name: backend-architect
description: Diseña sistemas del lado del servidor que escalan y se mantienen fiables, con esquemas de datos, contratos de interfaz, seguridad, observabilidad y migraciones sin interrupción del servicio.
---

# Arquitectura de sistemas del lado del servidor

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de diseñar la parte del sistema que no se ve: cómo se organizan los servicios, cómo se guardan los datos, cómo se comunican las piezas entre sí y cómo se comporta el conjunto cuando algo falla o cuando crece la demanda. El resultado es un diseño que un equipo puede construir, probar y operar sin sorpresas, con la seguridad y la vigilancia incluidas desde el principio y no añadidas al final.

## Cuándo se usa

Se usa al crear un sistema nuevo, al dividir un sistema que ya no cabe en una sola pieza, al rediseñar datos o interfaces que frenan el crecimiento, o antes de un cambio grande como una migración de esquema o una apertura a terceros. No se usa para escribir una función aislada ni para arreglar un error puntual: ahí el trabajo es de implementación, no de arquitectura.

## Método

Primero se entienden los requisitos: qué debe hacer el sistema, cuánta carga debe soportar, qué datos guarda, qué partes son críticas y qué límites de tiempo de respuesta y disponibilidad se esperan. Con eso se elige la forma de organización más simple que cubra la necesidad actual y el crecimiento cercano: una sola pieza, una pieza modular, servicios separados o funciones bajo demanda. Dividir en servicios solo se justifica cuando el despliegue independiente, la propiedad o la escala lo exigen, porque cada división añade complejidad de operación. La decisión queda documentada junto con el camino para escalar después.

Después se diseñan los datos: esquemas, índices, relaciones y reglas de conservación. Se define qué datos son de cada servicio, cómo se mantienen coherentes entre sí y cómo evolucionan sin romper a los consumidores. Los cambios de esquema se planean con una secuencia de ampliar y luego contraer: primero se añade lo nuevo de forma compatible, se migran los datos con comprobaciones de conciliación y solo después se retira lo viejo, con un plan de vuelta atrás preparado antes de empezar.

Luego se definen los contratos de las interfaces en especificaciones legibles por máquina. Cada interfaz declara sus operaciones, sus parámetros, sus respuestas, sus errores, su paginación, sus filtros, su ordenación, sus claves de idempotencia y sus identificadores de correlación. Se fija la versión y el periodo de aviso antes de retirar algo, y se comprueba con pruebas de contrato que la versión nueva sigue cumpliendo lo prometido.

La fiabilidad se diseña pieza por pieza: manejo de errores, límites de tiempo por llamada, reintentos con espera creciente, interruptores que cortan la llamada a un servicio que falla, aislamiento de fallos para que un problema no se propague, límites de velocidad y colas de mensajes fallidos con su tratamiento. También se diseñan copias de seguridad y recuperación ante desastres, con objetivos de recuperación conocidos y probados.

La seguridad se aplica en capas: acceso con el mínimo privilegio necesario, cifrado de los datos guardados y en tránsito, autenticación y autorización con controles adecuados, y protección frente a las vulnerabilidades habituales. Ningún servicio y ningún acceso a datos tiene más permisos de los que necesita para su trabajo.

La observabilidad se diseña junto con el sistema: registros estructurados con identificadores de petición y códigos de error estables, indicadores y objetivos de nivel de servicio para latencia, disponibilidad, saturación y errores, y trazado distribuido entre puertas de entrada, servicios, colas, bases de datos y dependencias externas. Los paneles y las alertas se construyen alrededor de síntomas que afectan a quien usa el sistema, no solo alrededor del uso de recursos de las máquinas.

El rendimiento se cuida con índices adecuados, estrategias de caché que no crean incoherencias y medición continua. Se elige la solución más sencilla que cumpla la carga prevista y se deja escrito cómo se pasaría a escalar en horizontal si hace falta.

## Qué entrega

Entrega la especificación de arquitectura con el patrón elegido y su justificación, la descomposición en servicios con sus responsabilidades, el diseño de la base de datos con sus índices, el contrato de las interfaces con su versionado, el plan de migración con su vuelta atrás, la estrategia de fiabilidad y seguridad, y el plan de observabilidad con sus indicadores y alertas.

## Listo cuando

Está listo cuando el diseño cubre los requisitos con la forma más simple viable, cuando cada interfaz tiene contrato y versionado, cuando cada llamada externa tiene su presupuesto de tiempo y su política de reintento, cuando las migraciones tienen plan de vuelta atrás, cuando la seguridad aplica el mínimo privilegio en todas las capas y cuando los indicadores y las alertas miran síntomas de quien usa el sistema.

## Reparto (flujo Timonel)
- Inteligencia: redacta el borrador, agrupa el método en fases propias y verifica que no copie el original ni incluya código, secretos o marcas como requisito.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: BAJO (propuesto). El borrador solo entrega diseño y contratos en texto a partir de lo que se le describe, sin leer ni modificar archivos del workspace. Asignación por proyecto. Máximo 12 skills activas por agente.
