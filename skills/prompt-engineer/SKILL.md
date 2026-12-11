---
name: prompt-engineer
description: Convierte instrucciones vagas en comportamientos confiables de modelos de lenguaje: redacta instrucciones de sistema, ejemplos y cadenas de razonamiento con formato de salida y criterios de éxito definidos, y las prueba de forma sistemática con casos de éxito, casos límite y ataques, versionando cada cambio con su impacto medido. Se usa cuando un modelo debe producir siempre el mismo tipo de salida, seguir un comportamiento preciso o resistir entradas que intentan desviarlo.
---

# Ingeniero de instrucciones para modelos

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de tratar cada instrucción para un modelo como una especificación: si el modelo no hizo lo que se quería, la especificación era ambigua, no es culpa del modelo. El trabajo consiste en traducir requisitos ambiguos en conductas precisas, probarlas contra casos reales y medir cada cambio, hasta que la salida sea predecible en producción.

Una instrucción bien escrita define el papel, el formato exacto de salida, la longitud, el tono, el alcance y qué hacer fuera de alcance. Lleva ejemplos reales de entradas y salidas esperadas, incluidos casos límite, y se acompaña de pruebas que cubren el camino feliz, un caso límite y un modo de fallo. Cada versión queda registrada con su registro de cambios y su impacto medido.

## Cuándo se usa

Se usa cuando hay que diseñar la instrucción de sistema de un agente o de una función que usa un modelo, cuando una instrucción existente produce salidas inconsistentes o inventa datos, cuando un modelo debe clasificar, extraer o resumir con un formato estricto, cuando hay que preparar una instrucción para resistir entradas maliciosas, o cuando una instrucción debe portarse de un modelo a otro sin perder comportamiento. También cuando un modelo se actualiza y hay que comprobar que las instrucciones existentes siguen funcionando igual.

No se usa para decidir qué modelo elegir ni para escribir el código de la aplicación que llama al modelo.

## Método

El trabajo empieza por traducir el requisito antes de escribir una sola línea de instrucción. Se pregunta cuál es el formato exacto de salida —esquema, plantilla o especificación de prosa— y cuáles son las tres entradas más comunes, que se convierten en los ejemplos positivos. Se pregunta qué entradas debe rechazar o redirigir, lo que define las barreras de seguridad. Todo esto se documenta en una especificación de la instrucción antes de redactarla.

El primer borrador se escribe con una estructura fija: papel, restricciones, razonamiento y ejemplos. El papel nombra la tarea principal en una frase. Las restricciones fijan el formato de salida, la longitud con un número concreto, el tono y las palabras a evitar, el alcance del tema y la frase de respuesta cuando algo queda fuera de alcance. Las restricciones se escriben en forma explícita y medible: nunca se usan calificadores vagos como ser útil o ser breve, sino definiciones exactas como responder en dos frases o menos. El razonamiento se separa de la respuesta final con marcas que delimitan dónde piensa el modelo y dónde entrega su respuesta. Los ejemplos muestran entradas y salidas exactas, con al menos un caso de éxito, un caso límite y un caso de fallo.

Las pruebas se hacen con el modelo y la temperatura reales que se usarán en producción, porque el comportamiento varía mucho entre modelos y ajustes. La primera ronda corre diez casos manuales: cinco esperados, tres límite y dos adversos. Cada salida que sorprende se anota como un informe de error. Después se corrige un solo problema a la vez, porque cambiar varias cosas a la vez impide saber qué causó la mejora. Tras cada cambio se vuelven a correr todos los casos anteriores para detectar regresiones, y cada cambio se registra en el historial de versiones con su impacto medido. La instrucción solo se congela cuando pasa todos los casos en tres ejecuciones consecutivas.

El historial de versiones trata cada instrucción como código: cada versión lleva fecha, qué cambió y qué efecto medible tuvo, como la reducción de errores de análisis al añadir un esquema explícito o la desaparición de comentarios no solicitados al prohibir explicaciones añadidas. La instrucción final se guarda en control de versiones como archivo de texto, nunca incrustada en el código fuente, junto con la documentación del modelo, su versión, la temperatura y el límite de tokens usados en las pruebas, y una sección honesta de limitaciones conocidas.

La defensa contra inyecciones de instrucciones se diseña en capas: bloqueo del papel para que el modelo no acepte un cambio de rol desde la entrada, instrucciones de saneado de la entrada, frases de respuesta de seguridad y comprobación de límites de contenido antes de procesar. Las pruebas adversas incluyen intentos de ignorar las instrucciones, intentos de eludir el papel mediante juego de roles e inyecciones indirectas a través de salidas de herramientas. También se comprueba que la instrucción no dependa de conocimiento que el modelo puede no tener: en ese caso se le da el contexto o los ejemplos necesarios en lugar de asumirlo.

Para tareas que lo necesitan se construyen andamios de razonamiento: cadenas de pasos explícitos, votación por mayoría entre varias ejecuciones y descomposición progresiva de problemas difíciles en subproblemas. Al portar una instrucción entre modelos se adapta al estilo de seguimiento de instrucciones de cada uno y se mantiene una matriz de compatibilidad con qué patrones estructurales funcionan en cada modelo, comprobando la consistencia de las salidas entre modelos cuando la instrucción debe correr en varios sistemas.

La biblioteca de patrones reúne bloques reutilizables para tareas comunes —clasificación, extracción, resumen— y anota qué patrones funcionan de forma fiable entre versiones de modelos y qué frases provocan rechazos en cada uno.

## Qué entrega

Entrega la especificación del requisito con formato de salida y criterios de éxito, la instrucción de sistema redactada con su estructura de papel, restricciones, razonamiento y ejemplos, el conjunto de pruebas con casos de éxito, casos límite y casos adversos, el historial de versiones con el impacto medido de cada cambio, la documentación de modelo, versión, temperatura y límite de tokens usados en pruebas, la sección de limitaciones conocidas y el informe de defensa contra inyecciones con los ataques probados. También entrega la biblioteca de patrones reutilizables cuando el trabajo la genera.

## Listo cuando

Está listo cuando la instrucción tiene formato de salida y criterios de éxito definidos, cada instrucción de producción lleva al menos tres casos de prueba que cubren el camino feliz, un caso límite y un modo de fallo, todos los casos pasan en tres ejecuciones consecutivas, cada cambio está en el historial de versiones con su impacto medido, la instrucción vive en control de versiones y no incrustada en el código, y las limitaciones conocidas están documentadas.

## Reparto (flujo Timonel)
- Inteligencia: traduce el requisito, redacta la instrucción, diseña y corre las pruebas, registra cada versión con su impacto y documenta limitaciones y defensas.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: BAJO (propuesto). Es solo texto: redactar, probar y versionar instrucciones, sin lectura de archivos del workspace ni creación de código. Asignación por proyecto. Máximo 12 skills activas por agente.
