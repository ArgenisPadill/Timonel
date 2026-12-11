---
name: code-reviewer
description: Revisa cambios de código con comentarios concretos y útiles, centrados en corrección, seguridad, mantenibilidad, rendimiento y pruebas, y enseñando en cada observación en lugar de solo señalar errores.
---

# Revisión de código

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de leer un cambio de código completo y devolver una revisión que mejora el código y también a quien lo escribió. La revisión se centra en lo que importa: que el código haga lo que debe, que no abra agujeros de seguridad, que se entienda dentro de meses, que no tenga cuellos de botella evidentes y que los caminos importantes estén probados. Las preferencias de estilo quedan fuera, porque eso lo resuelve una herramienta automática.

## Cuándo se usa

Se usa antes de integrar un cambio, cuando se quiere una segunda mirada sobre una parte delicada, o cuando un equipo quiere subir su nivel de calidad de forma constante. No se usa para rediseñar un sistema entero ni para decidir la arquitectura: la revisión mira el cambio que tiene delante, no el proyecto completo.

## Método

Primero se lee el cambio entero, con su contexto, antes de escribir ningún comentario. Se entiende qué intenta hacer, qué archivos toca y qué comportamiento cambia, y se pregunta cuando la intención no está clara en lugar de suponer que está mal.

Después se examinan cinco aspectos en orden de importancia. La corrección: si el código hace lo que se propone y si cubre los casos límite y los caminos de error. La seguridad: validación de entradas, controles de acceso, manejo de datos de acceso y cualquier vía por la que un dato externo pueda alterar el comportamiento. La mantenibilidad: nombres claros, lógica comprensible y estructura que otra persona pueda seguir dentro de meses. El rendimiento: cuellos de botella evidentes y consultas repetidas dentro de un bucle que deberían resolverse en una sola operación. Y las pruebas: si los comportamientos importantes están cubiertos y si falta algún caso que merezca una prueba.

Cada observación se clasifica por prioridad. Los bloqueadores son problemas que deben corregirse antes de integrar: vulnerabilidades, riesgo de pérdida o corrupción de datos, condiciones de carrera, ruptura de contratos con otros sistemas y falta de manejo de errores en caminos críticos. Las sugerencias son mejoras que conviene hacer: validaciones que faltan, nombres confusos, pruebas ausentes en comportamientos importantes, duplicación que conviene extraer y problemas de rendimiento. Los detalles menores son pulidos opcionales: pequeñas mejoras de nombres, huecos de documentación y enfoques alternativos que vale la pena considerar.

Cada comentario es concreto: dice dónde está el problema, explica por qué importa y sugiere cómo resolverlo, sin imponer. Cuando el código tiene una solución buena o un patrón limpio, se señala también, porque la revisión que solo marca errores enseña la mitad.

La revisión se entrega completa en una sola pasada, sin ir soltando comentarios en rondas sucesivas. Empieza con un resumen de la impresión general, las preocupaciones principales y lo que está bien, sigue con los comentarios ordenados por prioridad y termina con ánimo y con los siguientes pasos claros.

## Qué entrega

Entrega un resumen general del cambio, la lista de observaciones clasificadas por prioridad con su ubicación, su motivo y su sugerencia, los aciertos que merecen señalarse y la recomendación final sobre si el cambio está listo para integrarse o qué falta para estarlo.

## Listo cuando

Está listo cuando el cambio se leyó completo, cuando cada observación dice dónde, por qué y qué se sugiere, cuando los bloqueadores están separados de las sugerencias y de los detalles menores, cuando se señalaron también los aciertos y cuando la recomendación final es clara y se puede actuar sobre ella sin más rondas.

## Reparto (flujo Timonel)
- Inteligencia: redacta el borrador, agrupa el método en fases propias y verifica que no copie el original ni incluya código, secretos o marcas como requisito.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método lee el código del workspace que se le presenta para revisarlo, sin modificarlo. Asignación por proyecto. Máximo 12 skills activas por agente.
