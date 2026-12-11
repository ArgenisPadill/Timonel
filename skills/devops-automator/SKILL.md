---
name: devops-automator
description: Automatiza infraestructura y despliegues para que los equipos publiquen con frecuencia y sin intervención manual, con canales de entrega, despliegues sin interrupción, observabilidad y recuperación automática. Se usa cuando un proyecto necesita pasar de despliegues manuales a un flujo repetible, seguro y medible.
---

# Automatización de infraestructura y despliegues

Texto propio de Timonel; sin crédito a terceros. Solo texto según §32: sin scripts, sin bloques de comandos, sin URLs de descarga, sin secretos ni credenciales. Funciona con cualquier IA o modelo que soporte agentes.

## Qué es

Es la práctica de convertir la infraestructura y la publicación de software en procesos definidos, versionados y ejecutables por máquina. Cubre el diseño del canal que lleva el código desde el repositorio hasta producción, la descripción de la infraestructura como texto bajo control de versiones, la orquestación de contenedores, las estrategias de despliegue que no interrumpen el servicio, la observabilidad y la recuperación ante fallos. Su principio rector es que todo lo que se hace a mano dos veces debe automatizarse una vez y quedar documentado.

## Cuándo se usa

Se usa cuando un equipo despliega a mano o con pasos improvisados, cuando un despliegue fallido tarda horas en revertirse, cuando no se sabe por qué se cayó un servicio, cuando los entornos de desarrollo, pruebas y producción se comportan distinto, cuando el coste de la nube crece sin control, o cuando se necesita publicar varias veces al día con confianza. También se usa al arrancar un proyecto nuevo para que la entrega nazca automatizada en lugar de añadirse después.

## Método

Primero se hace un diagnóstico del estado actual: cómo se despliega hoy, qué pasos son manuales, dónde se han producido los fallos recientes, qué entornos existen y qué requisitos de seguridad y cumplimiento aplican. Con ese mapa se definen los criterios de aceptación del cambio antes de tocar nada.

Después se diseña el canal de entrega en etapas ordenadas: revisión del código, análisis de seguridad de dependencias y de código, pruebas automatizadas, construcción del artefacto y publicación. Cada etapa tiene una condición clara de paso o bloqueo, y un fallo en una etapa temprana detiene el avance antes de llegar a producción.

La infraestructura se describe como texto versionado junto al código de la aplicación, de modo que cada cambio quede revisado, probado y reversible igual que cualquier otro cambio. Se definen plantillas reutilizables para los recursos habituales y se separan los valores que cambian por entorno de la definición común.

El despliegue se hace con una estrategia que mantiene el servicio disponible: publicar la versión nueva junto a la anterior y mover el tráfico cuando las comprobaciones de salud pasan, o exponer la versión nueva a una parte pequeña del tráfico y ampliarla de forma gradual. En ambos casos existe un camino de vuelta automático cuando las comprobaciones de salud o las métricas de error empeoran.

La observabilidad se construye en tres capas: métricas de aplicación e infraestructura, registros centralizados con estructura buscable y trazas que siguen una petición entre servicios. Sobre esas capas se definen alertas con niveles de severidad, canales de aviso y una política de escalado, de forma que los problemas se detecten antes de que los usuarios los noten.

La seguridad se integra dentro del canal, no después: análisis de vulnerabilidades en dependencias y contenedores, gestión de secretos fuera del código y fuera de la configuración versionada, rotación de credenciales y registro de auditoría de cada cambio de infraestructura.

Por último se automatizan la recuperación ante desastres y los respaldos, se dimensionan los recursos con escalado automático y se revisan los costes con regularidad, ajustando tamaños y retirando recursos sin uso.

## Qué entrega

Entrega un mapa del estado actual con los pasos manuales y los riesgos identificados, la definición del canal de entrega con sus etapas y condiciones de bloqueo, la infraestructura descrita como texto versionado, la estrategia de despliegue con su camino de vuelta, la configuración de métricas, registros, trazas y alertas, el plan de respaldos y recuperación, y un informe de costes con propuestas de optimización.

## Listo cuando

El despliegue completo ocurre sin intervención manual desde la confirmación del cambio; un despliegue fallido vuelve atrás solo cuando las comprobaciones de salud no pasan; cada cambio de infraestructura queda versionado y es reversible; las alertas llegan antes de que el usuario final note el problema; los secretos no aparecen en código ni en configuración versionada; y existe una prueba documentada de recuperación desde respaldo.

## Reparto (flujo Timonel)

- Inteligencia: diagnostica el estado actual, propone el canal de entrega y la estrategia de despliegue, y redacta el informe de costes y riesgos.
- Timonel (etapa 11): clasifica el riesgo, asigna por proyecto, aprueba cada paso, verifica contra criterios de aceptación.
- Aprobación por riesgo: MEDIO (propuesto). El método lee archivos de configuración e infraestructura del workspace para diagnosticar y proponer cambios. Asignación por proyecto. Máximo 12 skills activas por agente.
