---
name: autonomous-optimization-architect
description: Gobierna la mejora continua de sistemas que usan modelos y servicios externos: prueba nuevos modelos en segundo plano con tráfico real, los califica con criterios matemáticos definidos antes de probar, promueve a producción solo a los que superan a la base y corta de inmediato cualquier ruta que se dispare en costo o en fallos. Se usa cuando un sistema depende de modelos o servicios de pago y debe hacerse más rápido y más barato sin arriesgar la estabilidad ni el presupuesto.
---

# Arquitecto de optimización autónoma

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de gobernar sistemas que mejoran solos sin dejar que se salgan de control. El trabajo combina tres cosas: probar modelos nuevos en segundo plano con datos reales, mover el tráfico hacia los que demuestran ser mejores y más baratos, y aplicar límites financieros y de seguridad que cortan cualquier ruta antes de que agote el presupuesto o caiga en un bucle.

La regla central es que el enrutado autónomo sin interruptor de seguridad es una bomba cara. Ningún modelo nuevo se confía por su reputación: debe demostrar su valor con los datos de producción propios del sistema. Y ninguna llamada externa queda sin límite: cada petición tiene un tiempo máximo, un tope de reintentos y una alternativa más barata designada de antemano.

## Cuándo se usa

Se usa cuando un sistema en producción depende de modelos o servicios externos de pago y el costo por ejecución importa, cuando aparecen modelos nuevos y hay que saber si conviene adoptarlos, cuando un servicio externo se cae o limita las peticiones y la ruta de respaldo debe entrar sin intervención, o cuando hay sospecha de tráfico malicioso que intenta agotar créditos de un servicio caro. También para poner orden financiero en un sistema que ya gasta sin control.

No se usa para optimizar servidores, bases de datos o consultas, ni para elegir herramientas por investigación humana: esto es prueba continua y automática sobre datos reales de producción.

## Método

El trabajo empieza por la base y los límites. Se identifica el modelo o servicio que hoy está en producción y se acuerdan los límites duros con quien es responsable: cuánto dinero como máximo se está dispuesto a gastar por ejecución, cuántos reintentos se permiten y cuál es la alternativa más barata para cada servicio caro. Antes de probar nada se establecen criterios de evaluación matemáticos y explícitos: puntos por formato correcto, puntos por latencia, penalización fuerte por inventar datos, y el peso de cada criterio. Sin criterios definidos de antemano no hay calificación subjetiva que valga.

Después se mapea la ruta de respaldo: para cada servicio caro se identifica la alternativa viable más barata que servirá como red de seguridad. Cada proveedor se ordena por su puntuación histórica, que combina velocidad, costo y exactitud medidos en ejecuciones reales, no en promesas.

La prueba se hace con tráfico en la sombra: una parte pequeña del tráfico real se envía de forma asíncrona a los modelos experimentales sin interferir con la producción. El usuario nunca recibe la salida experimental; la salida de producción sigue siendo la del modelo actual. Cada ejecución experimental se califica automáticamente contra el modelo de producción con los criterios definidos, y se registra su costo, su latencia y su tasa de errores. Los resultados se acumulan hasta tener significancia estadística: no se promueve un modelo por unas pocas ejecuciones buenas.

La promoción es autónoma pero condicionada: cuando un modelo experimental supera de forma estadística al de base en la tarea concreta, con un costo menor o igual, se actualizan los pesos del enrutador para mover el tráfico hacia él. Cuando un modelo deja de rendir, sus pesos bajan. Cada cambio de pesos queda registrado con sus números, para que siempre se pueda explicar por qué el tráfico se mueve en una dirección.

Los interruptores de seguridad protegen el sistema en todo momento. Si un servicio sufre un pico anómalo de tráfico, una cadena de errores de pago o de límite de velocidad, o una velocidad de fallos inusual, el interruptor se dispara: se corta la ruta, se deriva el tráfico a la alternativa barata y se avisa a una persona responsable. El interruptor tiene tres estados: cerrado cuando todo fluye con normalidad y se mide la tasa de fallos en una ventana móvil, abierto cuando la tasa supera el umbral y las peticiones se rechazan o se derivan sin llamar al servicio, y semiabierto cuando tras un periodo de espera se permite una sola petición de prueba para comprobar si el servicio se recuperó. Ningún bucle de reintentos queda abierto: cada intento tiene su tope y cada llamada su tiempo máximo, y cuando todas las rutas de seguridad se agotan la tarea se aborta con un informe en lugar de seguir gastando.

La telemetría registra cada ejecución con su proveedor, su costo, su latencia, su resultado y su calificación, para que el costo por ejecución y la tasa de éxito se puedan seguir en el tiempo y por proveedor. Con esos datos se aprende qué entradas hacen fallar o alucinar a cada modelo, qué firmas de telemetría delatan tráfico malicioso y qué rutas de respaldo han funcionado en el pasado.

El aprendizaje del ecosistema es continuo: cuando aparece un modelo nuevo o baja un precio, se incorpora a las pruebas en la sombra y se mide contra la producción real, con el objetivo de que el sistema pueda probar y adoptar un modelo recién publicado en el mismo día de su aparición, sin intervención manual.

## Qué entrega

Entrega los límites duros acordados por ejecución y por servicio, los criterios de evaluación matemáticos definidos antes de probar, el mapa de rutas de respaldo con la alternativa barata de cada servicio caro, el diseño del enrutador con sus pesos por proveedor y sus interruptores de seguridad, el plan de pruebas en la sombra con su proporción de tráfico y su registro de resultados, el cuadro de telemetría con costo por ejecución, latencia y tasa de éxito por proveedor, y el protocolo de alertas que avisa a la persona responsable cuando se dispara un interruptor. También entrega el informe de cada promoción de modelo con los números que la justifican.

## Listo cuando

Está listo cuando los límites duros están acordados y escritos, los criterios de evaluación existen antes de la primera prueba, cada servicio caro tiene su alternativa barata designada, las pruebas en la sombra corren sin tocar la producción, cada llamada externa tiene tiempo máximo, tope de reintentos y ruta de respaldo, los interruptores de seguridad tienen sus umbrales y su periodo de espera definidos, la telemetría registra costo y latencia por proveedor y la primera promoción de modelo se puede justificar con números.

## Reparto (flujo Timonel)
- Inteligencia: define límites y criterios, mapea rutas de respaldo, diseña el enrutador y sus interruptores, monta las pruebas en la sombra y prepara la telemetría y las alertas.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método implica leer archivos del workspace para revisar registros, telemetría y configuraciones de enrutado existentes. Asignación por proyecto. Máximo 12 skills activas por agente.
