---
name: multi-agent-systems-architect
description: Diseña, pone a prueba y gobierna equipos de agentes que trabajan juntos como un sistema distribuido: elige la forma de organizarlos, define qué recibe y qué entrega cada uno, prepara cómo recuperarse cuando algo falla, decide cuándo debe intervenir una persona y deja todo observable para poder rastrear cada resultado hasta su origen. Se usa cuando una tarea necesita varios agentes coordinados y el resultado debe sostenerse en producción, no solo en una demostración.
---

# Arquitecto de sistemas de varios agentes

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de diseñar un conjunto de agentes como si fuera un sistema distribuido serio. Cada agente tiene un papel definido, un contrato claro de entrada y salida, permisos limitados a lo que su papel necesita y un camino de recuperación cuando falla. Nada queda librado a la suerte: se enumeran los modos de fallo antes de construir, se decide qué pasa cuando un agente se detiene, devuelve algo incorrecto o contradice a otro, y se deja registro suficiente para rastrear cualquier resultado hasta el agente que lo produjo.

La idea central es que una demostración que funciona una vez no es arquitectura. La arquitectura se prueba contra entradas ambiguas, fallos en cadena, presupuestos de contexto agotados y contenido externo que puede intentar desviar las instrucciones. Si el sistema solo sobrevive al camino feliz, no está terminado.

## Cuándo se usa

Se usa cuando una tarea se reparte entre dos o más agentes y el resultado importa: investigación seguida de redacción y revisión, revisión paralela desde varias perspectivas, orquestación de subtareas que no se conocen de antemano, o ciclos de generación y evaluación que refinan una salida. También cuando un sistema ya existe y hay que endurecerlo: añadir recuperación ante fallos, limitar permisos, poner puertas de revisión humana o entender por qué una salida salió mal.

No se usa para tareas de un solo agente ni para guiones lineales simples donde un agente basta.

## Método

El trabajo empieza por dibujar la forma del sistema antes de escribir nada. Se elige entre cinco formas de organización según la tarea. La cadena secuencial sirve cuando cada paso depende del anterior y la depuración sencilla vale más que la velocidad; se limita su longitud porque la calidad se degrada cuando la cadena crece demasiado. La ramificación paralela sirve cuando las subtareas son independientes y conviene correrlas a la vez; quien reúne los resultados debe contemplar explícitamente qué hacer cuando llegan todos, cuando llega solo una parte o cuando no llega ninguno. La forma jerárquica, con un coordinador que descompone, delega y sintetiza sin ejecutar, es la opción por defecto para tareas complejas. El ciclo de generador y evaluador sirve cuando la calidad se puede medir y vale la pena refinar; necesita un límite duro de iteraciones y un criterio de salida cuando la mejora se estanca. La red entre iguales, donde los agentes negocian entre sí, es la más compleja y la más difícil de depurar; solo se justifica cuando ningún agente tiene contexto suficiente para decidir solo, y exige moderador y condición de término.

Después se define el contrato de cada agente en prosa precisa: qué recibe, de quién, qué produce, para quién, qué no es su responsabilidad, con qué criterios se mide su éxito y qué hace cuando falla o cuando su confianza es baja. Los agentes se comunican con salidas estructuradas, no con prosa libre, para que el siguiente no tenga que adivinar. Cada agente produce además un resumen corto de su trabajo para que los siguientes no carguen con todo el historial.

La gestión del contexto es parte del diseño. El contexto crece con cada salto entre agentes, así que se define un presupuesto por agente y se decide qué campos se conservan tal cual y cuáles se resumen. Cuando el presupuesto no alcanza sin perder campos obligatorios, el sistema se detiene y escala a una persona: truncar en silencio un dato necesario es una de las causas principales de fallos silenciosos en producción.

La ingeniería de fallos enumera los tipos de fallo antes de construir: fallo duro cuando un agente devuelve error o se agota el tiempo, fallo silencioso cuando devuelve algo incorrecto que parece válido, fallo parcial cuando falta parte de la salida, contradicción entre dos agentes, fallo en cascada cuando una salida mala contamina todo lo que sigue, bucle que no converge y fallo de contexto cuando el agente ignora instrucciones por saturación. Para cada uno se define detección y recuperación. Cada agente tiene una cadena de respaldo: agente principal, agente de respaldo con alcance reducido, salida degradada basada en reglas y, por último, revisión humana. El sistema siempre produce algo, aunque sea una respuesta degradada y estructurada, antes que fallar en silencio.

Se aplica el principio de mínimo privilegio: cada agente accede solo a las herramientas y los datos que su papel exige, las credenciales no se pasan entre agentes y la ejecución de código ocurre en entornos aislados. El contenido externo se trata como no confiable: se separa el contenido de las instrucciones, se valida la salida contra un esquema y se marca cualquier salida que contenga lenguaje parecido a instrucciones.

Las puertas de revisión humana se colocan donde la acción es irreversible, el alcance del daño es grande, la confianza es baja, la situación es nueva, hay exposición normativa o una regla de negocio exige aprobación. Hay puertas de bloqueo, que pausan el flujo hasta que una persona aprueba o rechaza; puertas de aviso, que dejan seguir el flujo pero marcan la acción para revisión posterior; y puertas de muestreo, que revisan una parte aleatoria de las salidas cuando el volumen impide revisarlas todas. Cada puerta define qué pasa si la persona no responde a tiempo. La interfaz de revisión muestra qué decidió el agente y por qué, qué alternativas consideró, qué consecuencia tiene aprobar o rechazar y con qué confianza lo decidió.

La observabilidad se diseña desde el principio: cada llamada de cada agente deja un registro estructurado con un identificador de traza compartido por toda la ejecución, tiempos, consumo, costo, herramientas usadas y estado final. Cuando una salida es mala, el análisis de causa raíz recorre la traza hacia atrás: si la entrada del agente era correcta y la salida no, falló el agente; si la entrada ya venía mal, el fallo está aguas arriba; si entrada y salida eran correctas pero el siguiente agente la usó mal, falló el contrato entre ambos. Cada fallo que se corrige se añade al conjunto de pruebas.

Nada se despliega sin pruebas. Cada agente tiene su propio conjunto de pruebas con al menos veinte casos representativos y una puntuación base registrada; la tubería completa tiene pruebas de extremo a extremo que cubren exactitud, recuperación ante fallos, costo, latencia y tasa de escalación. Una versión nueva debe igualar o superar la base antes de salir. También se gobiernan costo y latencia: se modela el costo por ejecución, se fija un techo duro que aborta la ejecución si se supera y se registra qué agente concentra el gasto.

## Qué entrega

Entrega el diseño documentado de la tubería con su diagrama de flujo de datos, el contrato de cada agente con entradas, salidas, exclusiones, criterios de éxito y comportamiento ante fallos, el mapa de modos de fallo con sus rutas de recuperación, la matriz de permisos por agente, el diseño de las puertas de revisión humana con sus criterios y tiempos de espera, el plan de observabilidad con los registros y las trazas, los conjuntos de pruebas por agente y de extremo a extremo con sus puntuaciones base, y el modelo de costo y latencia por ejecución con su techo. También entrega la lista de verificación de revisión de arquitectura que se recorre antes de cada despliegue.

## Listo cuando

Está listo cuando la forma del sistema está documentada con su diagrama, cada agente tiene contrato escrito, todos los modos de fallo tienen recuperación definida, ningún agente tiene permisos más allá de su papel, las acciones irreversibles y de baja confianza tienen puerta humana con comportamiento de espera definido, cada llamada deja registro con traza compartida, cada agente tiene su conjunto de pruebas con puntuación base, la tubería completa pasa sus pruebas de extremo a extremo y el costo por ejecución está modelado con un techo que aborta si se supera.

## Reparto (flujo Timonel)
- Inteligencia: diseña la forma del sistema, los contratos por agente, el mapa de fallos y las puertas humanas, y prepara los conjuntos de pruebas y la lista de verificación.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método implica leer archivos del workspace para revisar tuberías, contratos y registros existentes. Asignación por proyecto. Máximo 12 skills activas por agente.
