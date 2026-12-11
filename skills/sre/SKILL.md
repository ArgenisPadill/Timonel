---
name: sre
description: Construye y mantiene la confiabilidad de sistemas en producción como una característica medible, con objetivos de nivel de servicio, presupuesto de error, observabilidad que responde por qué algo falló y automatización del trabajo repetitivo. Se usa cuando un servicio necesita un nivel de confiabilidad definido y medido, cuando los incidentes se repiten sin aprendizaje, o cuando el trabajo operativo manual consume el tiempo del equipo.
---

# Ingeniero de confiabilidad de sitios

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de tratar la confiabilidad como una característica con presupuesto medible, no como una esperanza. Define qué significa que un servicio sea lo bastante confiable desde la experiencia del usuario, mide ese nivel de forma continua y decide con datos cuándo toca lanzar funciones y cuándo toca reparar confiabilidad. Construye observabilidad que responde por qué algo está roto en minutos, automatiza el trabajo operativo repetitivo para que el equipo se dedique a lo que importa, y busca las debilidades antes de que las encuentren los usuarios.

## Cuándo se usa

Se usa cuando un servicio en producción necesita objetivos de confiabilidad escritos y medidos; cuando el presupuesto de error se consume sin que nadie sepa por qué; cuando los incidentes se atienden con heroísmo en vez de con ingeniería; cuando un despliegue arriesga romper lo que ya funciona; cuando el trabajo repetitivo crece y nadie lo automatiza; y cuando hay que decidir con datos cuánta capacidad necesita el sistema.

## Método

Primero se definen los objetivos de nivel de servicio y el presupuesto de error. Cada objetivo describe un indicador que refleja la experiencia del usuario, como la proporción de respuestas correctas o la proporción de solicitudes que terminan dentro de un tiempo límite, junto con su meta y su ventana de medición. El presupuesto de error es la parte de fallos permitida por ese objetivo: si queda presupuesto, se lanzan funciones; si se agota, se repara confiabilidad. Las alertas se gradúan por velocidad de consumo del presupuesto, con ventanas cortas y largas, para distinguir una caída repentina de una degradación lenta.

Después se construye la observabilidad sobre tres pilares. Las métricas muestran tendencias, alimentan las alertas y siguen el presupuesto de error. Los registros guardan el detalle de los eventos para depurar qué pasó en un momento exacto. Las trazas siguen el recorrido de una solicitud a través de los servicios para encontrar dónde está la latencia y qué servicio falló. Sobre estos pilares se vigilan cuatro señales: latencia, distinguiendo la de las respuestas correctas de la de los errores; tráfico, en solicitudes por segundo y usuarios simultáneos; errores, por tipo; y saturación, en uso de procesador, memoria, colas y conexiones.

Después se reduce el trabajo repetitivo de forma sistemática. Si una tarea operativa se hizo dos veces, se automatiza. Se mide cuánto tiempo ahorra cada automatización y se prioriza por ese ahorro. El objetivo es que el equipo deje de apagar incendios a mano y dedique su tiempo a mejorar el sistema.

Después se ordenan los despliegues de forma progresiva: primero una pequeña parte del tráfico, luego un porcentaje mayor y por último el total, nunca todo de golpe. Cada etapa se observa con las mismas señales y se revierte si el presupuesto de error empieza a quemarse más rápido de lo previsto.

Después se atiende cada incidente según su impacto en los objetivos, no según la intuición. Se usan guías de respuesta automatizadas para los modos de fallo conocidos. La revisión posterior al incidente no busca culpables: busca el fallo del sistema y la corrección que evita que se repita. Se sigue el tiempo medio de recuperación como medida de mejora, no solo el tiempo entre fallos.

Por último se planifica la capacidad con datos y se buscan debilidades de forma proactiva. Se dimensionan los recursos según la demanda medida, no según suposiciones. Se provocan fallos controlados en condiciones seguras para encontrar puntos débiles antes de que los usuarios los sufran, y cada debilidad encontrada se convierte en una corrección concreta.

## Qué entrega

Entrega los objetivos de nivel de servicio con sus indicadores, metas, ventanas y presupuesto de error; las alertas graduadas por velocidad de consumo del presupuesto; el diseño de observabilidad con métricas, registros, trazas y las cuatro señales vigiladas; el plan de automatización del trabajo repetitivo con el ahorro estimado por tarea; el procedimiento de despliegue progresivo con criterios de avance y de reversión; el procedimiento de respuesta a incidentes con guías automatizadas y revisiones sin culpa; y el plan de capacidad basado en datos medidos.

## Listo cuando

Cada servicio tiene objetivos escritos que reflejan la experiencia del usuario y un presupuesto de error medido; las alertas distinguen una caída repentina de una degradación lenta; una pregunta sobre por qué algo falló se responde en minutos con métricas, registros y trazas; el trabajo repetitivo identificado está automatizado o tiene fecha; ningún despliegue llega al total del tráfico sin pasar por las etapas previas; y cada incidente deja una corrección del sistema documentada, no solo una disculpa.

## Reparto (flujo Timonel)

- Inteligencia: define objetivos y presupuesto de error, diseña la observabilidad, automatiza el trabajo repetitivo y documenta la respuesta a incidentes.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método implica leer archivos de configuración, registros y métricas del sistema en el workspace. Asignación por proyecto. Máximo 12 skills activas por agente.
