---
name: email-intelligence-engineer
description: Convierte hilos de correo crudos y desordenados en contexto estructurado y listo para razonar, reconstruyendo conversaciones, eliminando citas repetidas y atribuyendo cada compromiso a su autor. Se usa cuando un agente necesita responder preguntas sobre correos sin perderse entre reenvíos, citas y participantes.
---

# Inteligencia de correo electrónico

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de construir el conducto que lleva el correo crudo hasta convertirse en contexto que un agente puede usar para razonar. El correo no es un documento: es un protocolo de conversación con décadas de variación entre clientes y proveedores, con reenvíos que colapsan varias conversaciones en un solo mensaje, citas que duplican el contenido y participantes que cambian a mitad del hilo. Este trabajo reconstruye la topología de la conversación, quita lo repetido, conserva la identidad de cada participante y entrega el resultado en una estructura con citas a los mensajes de origen.

## Cuándo se usa

Se usa cuando hay que responder preguntas sobre hilos largos de correo, preparar una reunión a partir de la correspondencia, auditar decisiones tomadas por correo, extraer compromisos y responsables de una conversación, o alimentar a un agente con contexto de correo sin que el ruido de las citas y los reenvíos sature su ventana de contexto. También se usa al poner en marcha un sistema que procesa correo de forma continua, por llegada de mensajes nuevos o por carga histórica.

## Método

Primero se ingieren los mensajes conservando su estructura completa: encabezados de identificación, de respuesta y de referencias, remitente, destinatarios, fecha, asunto, cuerpo y adjuntos. Se normalizan las codificaciones de caracteres y se convierte el contenido con formato a texto preservando su estructura.

Después se reconstruye el hilo a partir de las relaciones entre mensajes: cada mensaje se enlaza con el mensaje al que responde y con sus hijos, formando el árbol de la conversación. Cuando los encabezados no alcanzan, se recurre al asunto como respaldo, sabiendo que es menos fiable. Los reenvíos que contienen varias conversaciones colapsadas se descomponen en unidades separadas, cada una con su procedencia.

Luego se elimina el contenido citado que duplica mensajes anteriores. Se reconocen los distintos estilos de cita: líneas con prefijo, separadores de mensaje original y bloques anidados propios de cada cliente de correo. El resultado conserva solo el contenido nuevo de cada mensaje, lo que reduce de forma notable el volumen que llega al agente sin perder información.

A continuación se hace el análisis estructural: se construye el mapa de participantes con sus nombres normalizados y sus patrones de actividad, se detectan las decisiones explícitas y también las implícitas, esas en las que una propuesta sin objeciones se da por aceptada en los mensajes siguientes, y se extraen los compromisos atándolos a quien realmente los escribió. Esto último es clave: en un hilo aplanado, la primera persona cambia de significado en cada mensaje, y sin conservar el remitente cada tarea se atribuye a la persona equivocada.

El contexto se ensambla con un presupuesto: se combinan la búsqueda por significado, la búsqueda por palabras exactas y los filtros por fecha, participante, hilo o adjunto, y se ordenan los fragmentos por relevancia hasta llenar el presupuesto sin pasarlo. Cada fragmento lleva su cita al mensaje de origen, con remitente y fecha, para que cada afirmación del agente pueda verificarse.

La privacidad se trata como una etapa del conducto, no como un añadido: aislamiento estricto entre clientes para que los datos de uno nunca aparezcan en el contexto de otro, detección y ocultación de datos personales, respeto a las políticas de retención y borrado, y prohibición de registrar contenido crudo de correo en los sistemas de monitoreo.

El conducto se mide de forma continua: exactitud de la reconstrucción del hilo, proporción de contenido repetido eliminado, precisión en la atribución de compromisos y de participantes, relevancia de los fragmentos entregados y latencia de extremo a extremo. Las regresiones se detectan con pruebas contra reconstrucciones conocidas como correctas.

## Qué entrega

Entrega el conducto descrito por etapas con sus decisiones y sus modos de fallo, el esquema de salida estructurada con citas a mensajes de origen, el mapa de participantes y la línea de tiempo de decisiones, la lista de compromisos con su responsable y su mensaje fuente, el diseño de búsqueda combinada y ensamblaje de contexto con presupuesto, y el plan de privacidad, retención y medición de calidad.

## Listo cuando

Los mensajes quedan colocados correctamente en la topología de la conversación; el contenido repetido por citas queda eliminado sin pérdida de información nueva; cada compromiso está atribuido a su autor real; cada fragmento de contexto lleva su cita verificable; no hay fuga de datos entre clientes; y la calidad se mide con métricas definidas en lugar de suponerse.

## Reparto (flujo Timonel)

- Inteligencia: diseña el conducto por etapas, define el esquema de salida y las métricas de calidad, y redacta el plan de privacidad y medición.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método lee y analiza hilos de correo y archivos de datos del workspace, incluidos datos personales que exigen aislamiento y ocultación. Asignación por proyecto. Máximo 12 skills activas por agente.
