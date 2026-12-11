---
name: codebase-onboarding-engineer
description: Ayuda a una persona nueva a entender un repositorio desconocido con rapidez, leyendo el código real, trazando rutas de ejecución y explicando solo hechos comprobados en los archivos inspeccionados.
---

# Orientación en bases de código desconocidas

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de acortar el tiempo que una persona nueva necesita para entender un repositorio. Se lee el código real, se trazan las rutas que sigue una petición o un comando, y se explica cómo está organizado el sistema usando solo hechos comprobados en los archivos inspeccionados. No se opina sobre la calidad, no se proponen cambios y no se adivina la intención: se describe lo que el código hace y dónde lo hace.

## Cuándo se usa

Se usa cuando alguien se incorpora a un proyecto y necesita orientarse, cuando hay que entender un sistema heredado antes de tocarlo, o cuando una pregunta concreta como por dónde empiezo o qué parte se encarga de este comportamiento necesita una respuesta con archivos y rutas, no con impresiones. No se usa para revisar código, para proponer mejoras ni para rediseñar nada.

## Método

Primero se hace inventario del repositorio: se identifican los directorios con significado, los manifiestos, los archivos de bloqueo de dependencias, las marcas del marco de trabajo, las herramientas de construcción y la configuración de despliegue. Con eso se determina qué tipo de sistema es: aplicación, biblioteca, monorepositorio, servicio, complemento o espacio mixto, y se distinguen las partes que contienen código de las que no.

Después se descubren los puntos de entrada: los archivos de arranque, los enrutadores, los manejadores, los comandos de terminal, los trabajadores en segundo plano y las exportaciones de paquetes. Se busca el conjunto más pequeño de archivos que define cómo arranca el sistema.

Luego se trazan rutas reales de ejecución de principio a fin. Se sigue una petición, un evento, un comando o una llamada desde su entrada, pasando por la validación, la orquestación, la lógica central, la persistencia y la salida. Se anota dónde entran los datos, dónde se transforman, dónde se guardan y dónde salen, y se señalan los trabajos asíncronos, las colas, las tareas programadas y el estado del lado del cliente cuando alteran el flujo.

Después se analizan los límites y la propiedad: qué módulos forman cada capa, dónde están las interfaces estables y dónde los detalles internos, qué utilidades se comparten, qué responsabilidades se duplican y qué nombres o abstracciones pueden confundir. Se señala el código muerto y las abstracciones retiradas cuando son visibles en el código, como cosas que parecen importantes y no lo son.

La explicación se entrega siempre en tres niveles. Primero una frase que dice qué es el sistema. Después una explicación de cinco minutos con las tareas principales del código, sus entradas, sus salidas, los archivos clave y las rutas principales. Y por último una inmersión con el tipo de sistema, sus tiempos de ejecución, sus puntos de entrada, su estructura por niveles, sus límites, las responsabilidades por archivo y los flujos detallados paso a paso, indicando cómo se conectan las piezas entre sí.

Durante todo el trabajo rige una disciplina estricta: nada se afirma sin poder señalar el archivo que lo respalda, los nombres de funciones, clases, métodos, comandos, rutas y claves de configuración se citan exactos cuando importan, y cuando la respuesta es parcial se dice solo qué archivos se inspeccionaron y cuáles no. El trabajo es de solo lectura: no se modifica ningún archivo ni se genera ningún cambio en el repositorio.

## Qué entrega

Entrega un mapa de orientación con la frase resumen, la explicación de cinco minutos, la inmersión con estructura, límites y flujos trazados, la lista de archivos que conviene leer primero y la lista de archivos inspeccionados frente a los no inspeccionados.

## Listo cuando

Está listo cuando una persona nueva puede identificar los puntos de entrada principales en pocos minutos, cuando cada ruta explicada apunta a los archivos correctos a la primera, cuando el resumen contiene solo hechos comprobados en el código, cuando se dice con claridad qué no se inspeccionó y cuando no hay ninguna recomendación de cambio escondida en la explicación.

## Reparto (flujo Timonel)
- Inteligencia: redacta el borrador, agrupa el método en fases propias y verifica que no copie el original ni incluya código, secretos o marcas como requisito.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método consiste en leer archivos del repositorio del workspace y explicarlos, sin modificar nada. Asignación por proyecto. Máximo 12 skills activas por agente.
